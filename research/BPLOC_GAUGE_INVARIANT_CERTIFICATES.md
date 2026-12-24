# Integrator card

- **Exact claims / labels:**
  1. `PROVED` (exact rational arithmetic): the corrected odd-`T` exterior latent posterior
     `delta_out = E[tau | exterior non-hit line holonomies]` satisfies `E[delta_out^2] = 2/5`
     at `K=2, m=1/2`, giving the exact per-cube witness `||P_x phi||^2 = m^2 E[delta_out^2] = 1/10 > 1/16 = m^4`
     (and the degenerate `K=1` case `E[delta_out^2]=m^2`, `m^2 E = m^4`). The inherited per-cube bound
     `||P_x phi||^2 <= m^4` is `COUNTEREXAMPLE`; the corrected per-mode ceiling is `m^2` (`=1/4` at `m=1/2`).
  2. `PROVED` (certified exact geometry/counting, 4D sign-character layered model, legal geometry
     `M=16, n'=4, b=2, n0=2, L0=8`): minimal gauge-invariant Wilson-loop modes have exact cube-averaged quotients
     `E_{n'}(f)/Var(f)` strictly above `1` (hence above `1-m^4`): a single plaquette loop gives `3/2`
     (`N_inter=384, N_match=0`); a matched `2 x 5` rectangle loop gives exact ratio `~2.691406` (certified lower bound
     `689/256` using `E[delta_out^2] <= 1`); an open `n'`-segment non-gauge mode gives exact ratio `~1.6875`
     (certified lower bound `27/16`), so the `1/10 > 1/16` effect is per-cube and not an averaged violation.
  3. `PROVED` (exact finite-dimensional certificate, 2D `Z_2` gauge-invariant layered toy on a `2 x 4` torus,
     16 links, 65536 configurations, 8-dimensional local gauge-invariant cycle space): the exact reduced Dirichlet
     matrix has eigenvalues `{1,1,3/2,3/2,3/2,3/2,3/2}` on the 7 nonconstant local gauge-invariant modes, so the
     sharp local quotient is exactly `inf E_2(f)/Var(f) = 1` (certified by rational Gram matrices, exact
     characteristic polynomial `(lambda-1)^2 (lambda-3/2)^5`, Sturm root isolation, rational LDL^T PSD certificates,
     and an exact rational eigenvector). This is `1 > 1-m^4=15/16 > 1-m^2=3/4`; no gauge-invariant local
     counterexample to `BP_loc(n,1-m^4)` and stronger `BP_loc(n,1)` holds in this finite realization.
  4. `PROVED` (deterministic common-mode `BP_loc(n',1)` control): exact seam-cancellation potential certificate on
     a non-path box graph plus exact product-Haar ANOVA count/rate identities `epsilon=(n'/M)^4=(n0/L0)^4`,
     single-link ratio `n'^4/n'^4=1`.
  5. Five explicit corruption tests (perturbed Dirichlet matrix, perturbed eigenvector, false Sturm bracket, false
     `delta_out` witness, false geometry count) and one corrupted seam label are all rejected by the verifier.
- **Scope:** finite-group constrained pure-link layered models and a finite 2D `Z_2` gauge-invariant toy; no actual
  finite-beta 4D `SU(2)` Wilson theorem, no breakthrough claim is made, no continuum/mass-gap claim. Actual-Wilson `(H1)`,
  `BP(n0,varpi)`, `BP_loc` and the Clay mass gap remain `OPEN`.
- **Constants:** `m^2=1/4`, `m^4=1/16`, `E[delta_out^2]=2/5`, witness `1/10`; plaquette ratio `3/2`; rectangle
  conservative lower bound `689/256`; open-segment conservative lower bound `27/16`; sharp finite-toy quotient `1`;
  deterministic rate `epsilon=(n0/L0)^4` (`1/256` at `n0=2,L0=8`).
- **Files:** `REPORT.md` (this), `checks.py` (pure Python 3 stdlib, exact `Fraction` arithmetic), `checks.log`
  (**47 PASS / 0 FAIL**, exit 0).
- **One-line public summary:** Exact rational certificates fix the gauge-invariant `BP_loc` margin picture in
  layered sign-character models: the non-gauge `m^4` per-cube bound is refuted (`1/10 > 1/16`), every certified 4D
  gauge-invariant loop family has averaged quotient `>1`, and a finite gauge-invariant `Z_2` layered toy has exact
  sharp quotient `1` (with corruption-tested PSD/Sturm certificates).
- **Opening exploited:** inherited phase-selection proof of `BP_loc(n',1-m^4)` and its odd-`T` exterior-posterior
  erratum; exact local quotient `inf_f E_{n'}(f)/Var(f)` for Def.-83 gauge-invariant local test functions, with
  the deterministic common-mode `BP_loc(n',1)` model as maximal-rate control.
- **Ledger item moved:** `BP_loc` margins (gauge-invariant local side): exact finite realization quotient certified at
  `1`; 4D minimal/matched gauge-invariant loop families certified strictly above `1`; non-gauge per-cube witness
  isolated from Def.-83 local gauge-invariant `f`.

---

# Exact certificates for gauge-invariant `BP_loc` margins in layered sign-character models

## 1. Setting and corrected phase formula

Consider the finite-group constrained pure-link layered sign-character model on the periodic 4D torus
`Lambda_M` (`M=bL_0`, `b=2^k>=2`, `n_0>=2`, even `L_0>=2n_0+4`, fine cube `n'=bn_0`), with a finite group `G`,
nontrivial homomorphism `chi:G->{+/-1}`, and latent `tau_t in {+/-1}` uniform per time slice. Conditional on
`tau_t`, independent line holonomies `sigma_y` on direction-1 lines have density
`q_{tau_t}(h)=(1+tau_t m chi(h))/|G|` relative to Haar; conditioned on `sigma_y`, the `M` links on each
direction-1 line are i.i.d. Haar subject to product `sigma_y`; all other links are Haar and time slices are
independent, with temporal links i.i.d. Haar and no temporal plaquettes. Every box of side `<= M/2` has
product-Haar marginal.

For a cube translate `V_x` of side `n'` and a direction-1 line `ell` meeting `V_x`, write `P` for the product of the
`n'` inside links of `ell cap V_x` and `D_ell` for the product of its `M-n'` exterior links. Let `H_t` be the
`n'^2` direction-1 lines hit by `V_x` in time slice `t` and let `K=M^2-n'^2` be the non-hit lines of that slice.
With `delta_out = E[tau_t | exterior non-hit line holonomies] = O_out/E_out`, the corrected formula for a basis
mode carried by `chi` on all `n'` inside links of a nonempty set `T subset H_t` of hit lines is
`P_x phi = m^{|T|} chi(D_T) delta_out^{|T| mod 2} phi_out`. For `A subset links(V_x)`:
\[
\|P_x\phi\|_2^2 = \begin{cases} m^{2|T|}, & |T|\ \text{even},\\ m^{2|T|} E[\delta_{\rm out}^2], & |T|\ \text{odd},\end{cases}
\]
with `E[delta_out^2] <= 1`, so the per-mode ceiling is `m^2`, not `m^4`. At `K=2, m=1/2` exact enumeration gives
`E[delta_out^2]=2/5`, hence `||P_x phi||^2=1/10 > 1/16 = m^4`; at `K=1`, `delta_out = m chi_1` so
`E[delta_out^2]=m^2` and the old two-line check is degenerate. `checks.py` verifies the binomial and brute-force
evaluations agree for `K=1..4`, `K=240` lies in `[m^2,1]` (close to `1`), and the corrected `m^2` ceiling holds on a
rational grid.

## 2. Certified 4D gauge-invariant loop geometry

For a local basis mode with support `A` in the layered sign model, define
`N_inter(A) = #{x: V_x cap A != empty}` and `N_match,k(A)` the number of cube anchors where `A cap V_x` is exactly
the union of full inside segments of an even/odd matched line set `T` of size `k`, all carrying `chi`. Using the
corrected phase formula, the averaged ratio for a basis mode is
\[
\frac{E_{n'}(\phi)}{Var(\phi)}
= \frac{1}{n'^4}\Bigl(N_{\rm inter}(A) - \sum_{k\ \rm even} N_{{\rm match},k}(A) m^{2k}
  - \sum_{k\ \rm odd} N_{{\rm match},k}(A) m^{2k} E[\delta_{\rm out}^2]\Bigr).
\]
`checks.py` §B enumerates all `16^4=65536` cube anchors exactly at legal geometry `M=16, n'=4, b=2, n_0=2, L_0=8`
and certifies:

| mode (all supported in a local box of side `<= M/2`) | `N_inter` | matched histogram | exact / conservative ratio |
|---|---:|---|---:|
| single plaquette Wilson loop (4-link square, L-shaped base set) | 384 | `{}` | exact `384/256 = 3/2` |
| matched rectangle loop, 2 horizontal runs length 5 + 2 connectors | 704 | `{1:48, 2:48}` | exact `~2.691406`; conservative `>= (704-48*1/4-48*1/16)/256 = 689/256` |
| open `n'`-segment on one line (non-gauge-invariant) | 448 | `{1:64}` | exact `~1.6875`; conservative `>= (448-64*1/4)/256 = 27/16` |
| single link (product-Haar ANOVA equality mode) | 256 | `{}` | exact `256/256 = 1` |

The conservative bounds replace the unknown `E[delta_out^2] <= 1` for odd matched sets by its certified upper bound
`1` (and the exact value at `K=240` gives the slightly larger exact ratios shown). Thus minimal gauge-invariant
Wilson-loop modes and the tested matched loop have averaged quotient strictly larger than `1`, hence do not violate
`BP_loc(n',1-m^4)` (nor `BP_loc(n',1)`). The non-gauge open-segment mode has per-cube norm `1/10 > m^4` in the
`K=2` line toy (or `m^2 E[delta_out^2]` with `E[delta_out^2]` near `1` at `K=240`) yet its cube-averaged quotient is
still `>1`; the per-cube and averaged notions must not be conflated.

## 3. Exact finite 2D `Z_2` gauge-invariant layered toy

A finite realization of the sign-character construction is the 2D torus of size `4 x 2` (`Z_2` links, 8 vertices,
16 links). Horizontal direction-1 lines (two rows of length 4) carry line holonomies `sigma_0, sigma_1` with latent
mixture `rho = 1 + m^2 sigma_0 sigma_1`; vertical links are independent Haar. At `m=1/2` the scaled integer weights
are `w=16+4 sigma_0 sigma_1`, total `Z=16*2^16=1048576`. The local box (bases `x in {0,1}`, all `y`) has 8 links;
its gauge-invariant cycle space has dimension 8 (7 nonconstant characters).

For the 8 cube anchors (cube side `n=2`; each of the 4 link sets occurs twice) we compute exact rational conditional
expectations `P_x` on the 8 local cycle characters. The variance Gram matrix is exactly `G=I_8` under `mu`; with
`B_avg = (1/4) sum_x <P_x f,P_x g>_mu` and `|X|/n^2=8/4=2`, the Dirichlet matrix is `E=2G-B_avg`. On the 7
nonconstant local gauge-invariant modes:
\[
\operatorname{diag}(E) = (3/2,\,1,\,3/2,\,1,\,3/2,\,3/2,\,3/2), \qquad \text{off-diagonals }0.
\]
Hence the exact sharp quotient is `inf E_2(f)/Var(f) = 1` (attained by the two equality modes), and the finite toy
satisfies `BP_loc(n,1)` for gauge-invariant local functions, with `1 > 1-m^4=15/16` and `1 > 1-m^2=3/4`.

To exercise dense PSD/spectral certification, apply the invertible integer congruence `T_{ij}=1_{i<=j}` to form
`G_T=T^T G T` and `E_T=T^T E T`; `G_T` is positive definite and `M=G_T^{-1} E_T` has exact characteristic
polynomial `(lambda-1)^2 (lambda-3/2)^5` (all rational coefficients checked). `checks.py` §C certifies:
`E_T-(1-1/100)G_T` is positive definite by exact rational symmetric `LDL^T` (7 positive pivots);
`E_T-G_T` is positive semidefinite of rank 5 (5 positive pivots, zero remainder); Sturm sequences of the
squarefree characteristic polynomial isolate one distinct root in `(1-1/100,1+1/100)`, one in
`(3/2-1/100,3/2+1/100)`, none below `1-1/100`; an exact rational null vector `v` of `E_T-G_T` satisfies
`E_T v = G_T v` and quotient exactly `1`.

Scope note: this is a reduced 2D `Z_2` gauge-invariant toy, not the 4D `SU(2)` Wilson measure and not the full
4D `M=16, n'=4` gauge-invariant local space; it is a certified exact decision for the finite realization and a
concrete no-violation control for the erratum.

## 4. Deterministic common-mode control (`BP_loc(n',1)`)

`checks.py` §D verifies the finite core of the deterministic common-mode layered control:
(a) on the non-path subgraph of a spatial box (`M=8, b=2`, box side `s=4`, 64 vertices) integer potentials
`p(y)-p(x)=1` on special non-path edges and `0` on all other non-path edges are consistent around every cycle
(no nonzero signed special count). Corrupting one special label by `1->0` is detected as a nonzero cycle residual.
(b) For legal geometries `(b,n_0,L_0)=(2,2,8),(2,3,10),(4,2,8),(8,2,10)`, the cube-chain contraction rate is
exactly `epsilon=(n'/M)^4=(n_0/L_0)^4` (`1/256` at `n0=2,L0=8`), independent of `b`; the product-Haar single-link
ANOVA ratio is exactly `n'^4/n'^4=1` (maximal `BP_loc` rate). This matches the surviving deterministic separator
input `BP_loc(n',1)` and serves as the maximal-margin control for the sign-character computations above.

## 5. Corruption tests

All certificate verifiers are tested against deliberate corruptions and reject every one (`checks.log`):
- **E1:** lowering one diagonal entry of `E_T` by `1/8` makes `E_T-(1-1/100)G_T` fail exact PSD/LDL verification.
- **E2:** changing one coordinate of the exact eigenvector makes the residual `(E_T-G_T)v` nonzero.
- **E3:** asking Sturm for roots in the wrong interval `(1+1/100, 3/2-1/100)` returns `0` (bracket rejected).
- **E4:** replacing the exact witness `1/10` by `1/11` fails the exact equality check against `m^2 E[delta_out^2]`.
- **E5:** replacing plaquette `N_inter=384` by `383` fails the exact geometry certificate.
- **D2:** flipping a special seam label fails the cycle-potential consistency check.

## 6. Result, ledger change, and remaining open scope

- **Opening -> result -> ledger change:** the inherited `BP_loc(n',1-m^4)` proof was invalidated by the odd-`T`
  exterior posterior (`1/10 > 1/16`). This computation shows: (i) the witness is non-gauge-invariant per-cube; (ii)
  certified 4D gauge-invariant loop modes have cube-averaged quotient strictly `>1`; (iii) in a genuine finite
  gauge-invariant `Z_2` layered realization the exact sharp quotient is `1`, with corruption-tested rational
  PSD/LDL/Sturm certificates. The gauge-invariant `BP_loc` margin therefore survives at rate `1` in the certified
  finite model and no gauge-invariant violation of `1-m^4` is found.
- **Labels:** exact arithmetic, finite 2D toy, 4D loop geometry counts, PSD/Sturm certificates, seam/ANOVA control,
  and corruption rejections are `PROVED`/certified; the inherited `||P_x phi||^2<=m^4` per-cube bound is
  `COUNTEREXAMPLE`; a full all-loop universal proof of `BP_loc(n',1)` for Def.-83 gauge-invariant local `f` in the
  4D sign-character layered model (including crossing-mode outside-support orthogonality and the all-loop
  combinatorial inequality) remains `OPEN` (proof sketch: single-link equality modes and matched-line reductions
  all point to `E/Var>=1`). Actual 4D `SU(2)` Wilson `(H1)`, `BP(n0,varpi)`, `BP_loc`, `(H2)`, and the mass gap
  remain `OPEN`.
- **Consumer:** downstream users of the layered sign-character `BP_loc` margin should cite the erratum and use the
  certified quotient `1` for the finite gauge-invariant realization / conservative `>1` bounds for the listed 4D
  gauge-invariant loop modes; do not cite `BP_loc(n',15/16)` as established.

## 7. Reproducibility and credits

Run from this directory: `python3 checks.py` (pure Python 3 stdlib, exact `Fraction` arithmetic, deterministic;
`47 PASS / 0 FAIL`, exit 0; output in `checks.log`). Prior internal inputs: the inherited layered sign-character
model and phase-selection proof; the odd-`T` erratum/corrected formula `P_x phi=m^{|T|} chi(D_T) delta_out^{|T| mod 2}`
and the `1/10 > 1/16` witness; the deterministic common-mode `BP_loc(n',1)` model (`epsilon=(n0/L0)^4`, seam
cancellation, product-Haar ANOVA); the compression/separator context. No external material is copied; prior
scope ceilings stand (actual 4D `SU(2)` Wilson and Clay remain open; no breakthrough claim is made).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
