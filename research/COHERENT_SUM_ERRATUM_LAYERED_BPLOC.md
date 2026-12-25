# Integrator card

- **Exact claims / labels:**
  1. `COUNTEREXAMPLE` / `ERRATUM` (exact rational, constrained pure-link layered class): the `n'`-link response operator `R_g` does not have norm `beta_{n'}(g) = max_rho |c_rho| / d_rho^{(n+1)/2}` for irreps of dimension `d > 1`. Each normalized chain basis mode has image norm squared `|c_rho|^2 / d^{n'+1}`, but the `d^{n'-1}` intermediate-index modes have identical images and add coherently. The exact norm is `Lambda(g) = max_rho |c_rho| / d_rho`. Exact brute force over the dihedral group `D8` with its 2D real character `chi_2` (`c=1`, `d=2`, `Gmax=2`, `v=1`) over all `D8^2` and `D8^4` tuples gives single-mode norms squared `1/8` (`n'=2`) and `1/32` (`n'=4`), while the normalized coherent sum gives quotient `1/4 = Lambda^2` in both cases (factor `d^{n'-1}=2,8`).
  2. `COUNTEREXAMPLE` (exact rational certificate, constrained layered class): the claimed cube bound `||P_x restricted to W_x||^2 <= m^2 beta_{n'}(g)^2` is false. At legal `D8` parameters `m=1/4` (`m Gmax = 1/2 < 1`), `g=chi_2`, `n'=4`, `K=240` non-hit lines, the exact posterior factor satisfies `rho_240 >= rho_8 = 79429921779019309/214738561342504960 > 1/8` (monotonicity), hence `m^2 Lambda^2 rho_240 >= m^2 Lambda^2 rho_8 = 79429921779019309/13743267925920317440 > 1/512 = m^2 beta_4^2`. The proof of the stronger class theorem at rate `1 - m^2 beta_{n'}^2` fails at this bound; whether the global `BP_loc` inequality at that rate holds by geometric redundancy is `OPEN` (not claimed).
  3. `PROVED` corrected rate (certified parallel exact audit, independently re-audited here): for compact `G`, real central mean-zero `g` with variance `v > 0` and `0 < m Gmax < 1`, and both latent layered versions,
     `BP_loc(n', 1 - m^2 Lambda(g)^2 rho_K(g,m))` holds, with `Lambda(g) = max_rho |c_rho|/d_rho` and geometry-specific posterior factor `rho_K(g,m) = E[delta_t^2]` (`delta_t = (Z_+ - Z_-)/(Z_+ + Z_-)` from the `K` non-hit lines); uniformly `BP_loc(n', 1 - m^2 Lambda(g)^2)`. For sign characters `Lambda=1` and the rate `1 - m^2` (3/4 at `m=1/2`) is unaffected. For SU(2) classes `Lambda^2 <= v/4` (no `n'` suppression), so `BP_loc(n', 1 - m^2 v/4)`.
  4. `PROVED` corrected constants / `ERRATUM`: the prior compact-group table rows for `S3` standard 2D, `D8` 2D, `Q8` 2D, and `SU(2)` fundamental at `m=1/2` have `Gmax=2`, so `m Gmax=1` is the boundary of the strict positivity domain `m Gmax<1`; the quoted `127/128` (`n'=4`) and `511/512` (`n'=6`) SU(2) rates are withdrawn. Corrected `Lambda`-rate for `Tr_fund` (`Lambda=1/2`, `v=1`): uniform `1 - m^2/4`, giving `63/64` at legal `m=1/4` and `15/16` at the boundary limit `m -> 1/2`, not `127/128`. Sign `3/4`, Q8 mixed `15/16`, `SU(2)` adjoint `323/324` at `m=1/6`, and `U(1)` cosine `15/16` at `m=1/2` are consistent and certified.
  5. `COUNTEREXAMPLE` / adopted errata (finite algebra and finite-torus actual-Wilson data): the two-block full-space H2 identity `C_A^{min,full} = max(C_A^{min,gi}, 1/lambda_min^perp)` is false; the exact four-block splitting `A'^perp = W direct-sum K_g` has `Q=I, P=0, T_c != 0` on `W` and a coupled `W-K_g` Schur criterion, with exact 1D `Z2` `W`-floors `2/3` (Haar) and `6/7` (weights `(3,1)`). Direct spectral statements survive: `lambda_min^perp <= 1`, `limsup_{beta->inf} lambda_min^perp <= ((n'-1)/n')^3` on fixed tori, and small-coupling optimized `lambda_min^perp = 1 - 3 beta_W^2/(8n') + O(beta_W^4)` (the fixed single-link trial quotient `1 - 3 beta_W^2/(16n')` is a distinct weaker quantity). Zero-coupling sharp `BP`/`BP_loc` margin is `1+2/n` (single plaquette, three link-base sites, anchor count `n'^3(n'+2)`), not `(1+1/n)^2`.
  6. `PROVED` finite fixed torus, small coupling (adopted): actual 4D SU(2) Wilson H2 holds on both the gauge-invariant space `A'` and full space for `0 < beta_W < beta_1`, with `beta_W=0` constants `C_A'=(n'+1)/(n'+2)`, `C_B'=3/2`, and strict `C_A^{min,full} > 1 > C_A^{min,gi}`. Finite volume only; no torus uniformity, all-beta, continuum, or mass-gap claim.
  7. `PROVED` / `COUNTEREXAMPLE` (constrained pure-link layered class) separators survive the rate correction: deterministic common-mode compact-`G` model (including SU(2)) has `BP_loc(n',1)` at `eps=(n0/L0)^4`, `E'=0`, `Var=v>0`, `C_A=+infinity`, so `E+FVC+(H1)+RP/rank-one transfer+BP_loc(n',1)` does not imply `(H2)_diag`; non-path real-class separator gives `C_A >= [(b^2-1)^2/b^4] m^2 v L0/n0` (`9/64 L0/n0` at `b=2,m=1/2,v=1`). The actual-Wilson avoiding property is finite-beta isotropic temporal-spatial plaquette curvature coupling (full 4D Gibbs locality, non-rank-one transfer, coupled wrapping holonomy); this is qualitative, not an actual-Wilson proof.
  8. `OPEN` (actual 4D SU(2) Wilson): all-beta/all-tori `(H2)`, `(H2)_diag`, `(H1)`, `BP(n0,varpi)`, `BP_loc`, uniform `lambda_min^perp` and four-block `W-K_g` control, `(X_avg)`, `(BL)`, UV-wing `(GC*)`/`(CD-poly-W)`/`(SVG-W)`, `E`/`FVC`, mass gap, and Clay. The finite-torus small-coupling result does not close any of these.
- **Scope:** exact finite-group/compact-class operator algebra; constrained pure-link layered measures with no temporal plaquettes; finite-dimensional compression algebra; finite fixed-torus small-coupling actual 4D SU(2) Wilson H2 from adopted prior work. No continuum construction, uniform weak-coupling theorem, or mass-gap/Clay claim.
- **Constants:** `Lambda(chi_2 on D8/S3/Q8/2T/SU(2) fund) = 1/2`; `Lambda(A4 3D, SU(2) adjoint) = 1/3`; `Lambda(SU(2) spin-3/2) = 1/4`; `Lambda(sign) = 1`; `beta_2^2 = 1/8`, `beta_4^2 = 1/32`; `Lambda^2 = 1/4`; ratio `d^{n'-1} = 2, 8`; `rho_1=1/16`, `rho_2=19/160`, `rho_4=159053/734720`, `rho_8=79429921779019309/214738561342504960`, `rho_12=17814729174703476474243203929786055/36680187087169549907930222415577088`; `m^2 Lambda^2 rho_8 = 79429921779019309/13743267925920317440 > 1/512`; `K_min = 16^2 - 4^2 = 240`; corrected rates: sign `3/4` at `m=1/2`, `Tr_fund` `63/64` at legal `m=1/4`, boundary limit `15/16`, adjoint `323/324` at `m=1/6`, `U(1)` cos `15/16` at `m=1/2`; SU(2) universal `Lambda^2 <= v/4`; retained: sign `1/10 > 1/16`, separator `9/64 L0/n0`, `1+2/n`, four-block `W`-floors `2/3, 6/7`.
- **Files:** `REPORT.md`, `public_checks.py`, `public_checks.log` (pure Python 3 standard library, deterministic exact `Fraction` arithmetic; 55 PASS / 0 FAIL, exit 0).
- **One-line public summary:** Exact coherent-sum counterexample and erratum to the `n'`-link response constant and `m^2 beta_{n'}^2` cube bound in layered nonabelian separators: the true norm is `Lambda(g) = max |c_rho|/d_rho`, giving the valid `BP_loc` rate `1 - m^2 Lambda^2 rho_K >= 1 - m^2 Lambda^2`, with legal-domain/rate corrections, four-block compression adjudication, and the finite-torus small-coupling actual-Wilson H2 status.
- **Opening exploited:** the compact/class-function layered `BP_loc` theorem and its `n'`-link response constant `beta_{n'}(g)`; the exact single-link convolution audit and `D8` operator-level coherence counterexample; the phase-selection erratum chain; the gauge-compression two-block repair; the finite fixed-torus small-coupling actual-Wilson H2 theorem; and the layered separators.
- **Ledger item moved:** campaign C08 ledger items L2 (`BP_loc` margins) and L3 (nonabelian layered separators / real class functions / SU(2) classes), with Chief verdict-card adjudication of L1-L8 and propagation of errata to consumer bridges.

# Coherent-sum erratum for `n'`-link response constants and layered `BP_loc` rates

## 1. Setting and the disputed constant

In the constrained pure-link layered model, fix a compact group `G` and a real central mean-zero class function `g` with Haar variance `v = int g^2 > 0`, supremum `Gmax = ||g||_inf`, and `0 < m < 1/Gmax`. On each time slice `t`, draw `tau_t in {+1,-1}` uniformly; conditional on `tau_t`, draw line holonomies `sigma_{y,t}` independently with density `q_{tau_t}(h) = (1 + tau_t m g(h)) dHaar(h)`; conditional on `sigma_{y,t}`, draw the `M` links on direction-1 line `ell_{y,t}` i.i.d. Haar with product `sigma_{y,t}`. All other links and all temporal links are Haar; time slices are independent and there are no temporal plaquettes. Every contractible box of side at most `M/2` has product-Haar marginal.

For a cube `V_x` of side `n'` and one hit time slice, the exact conditional density of the interior direction-1 links relative to product Haar is
`L_t = sum_{T subset H_t} m^{|T|} kappa_{|T|}(delta_t) prod_{ell in T} g(P_ell D_ell)`,
where `H_t` is the set of `n'^2` hit lines, `kappa_even = 1`, `kappa_odd(delta) = delta_t = (Z_{t,+} - Z_{t,-})/(Z_{t,+} + Z_{t,-})`, `Z_{t,+-} = prod_{ell not in H_t}(1 +- m g(sigma_ell))`, `P_ell` is the inside segment product, and `D_ell` the exterior segment product.

For a real class function `g`, Peter-Weyl gives `g = sum_rho c_rho chi_rho` with `c_rho = int g conj(chi_rho) dHaar`, variance `v = sum_rho |c_rho|^2`, and single-link convolution operator `C_g h(D) = E_P[g(P D) h(P)]`. On the matrix coefficients of an irreducible representation `rho` of dimension `d_rho`, `C_g` acts as the scalar `c_rho / d_rho`; hence
`Lambda(g) := ||C_g||_{L^2(G)->L^2(G)} = max_rho |c_rho| / d_rho <= sqrt(v) <= Gmax`.

Define the `n'`-link response `R_g: L^2(G^{n'}) -> L^2(G)` by
`(R_g phi)(D) = E_{U_1,...,U_{n'}}[conj(phi(U_1,...,U_{n'})) g(U_1 ... U_{n'} D)]`.
A parallel compact-group report asserted `||R_g|| = beta_{n'}(g) := max_rho |c_rho| / d_rho^{(n+1)/2}` and used the cube bound `||P_x restricted to W_x||^2 <= m^2 beta_{n'}(g)^2`, yielding rate `1 - m^2 beta_{n'}(g)^2`. Both claims are wrong for `d > 1`.

## 2. Exact operator norm of `R_g` (`PROVED`, finite algebra)

Let `rho` be an irreducible unitary representation of dimension `d`, and for a multi-index `a = (a_0,...,a_{n'}) in {1,...,d}^{n'+1}` let
`phi_a(U_1,...,U_{n'}) = d^{n'/2} prod_{i=1}^{n'} rho_{a_{i-1}, a_i}(U_i)`, an orthonormal product basis mode of `L^2(G^{n'})`. Schur orthogonality `int conj(rho_{ij}(U)) rho_{kl}(U) dU = delta_{ik} delta_{jl}/d` gives
`(R_g phi_a)(D) = c_rho d^{-n'/2} rho_{a_{n'}, a_0}(D)`.
Since the matrix coefficient `rho_{a_{n'}, a_0}` has `L^2` norm squared `1/d`, a single mode has norm squared `|c_rho|^2 / d^{n'+1} = beta_rho^2`.

However, for fixed outer indices `(a_0, a_{n'})`, all `d^{n'-1}` choices of the intermediate indices `(a_1,...,a_{n'-1})` have the same output `rho_{a_{n'}, a_0}(D)`. A normalized coherent sum of those `d^{n'-1}` orthonormal modes has input norm 1 and output norm squared
`d^{n'-1} * |c_rho|^2 / d^{n'+1} = |c_rho|^2 / d^2 = (|c_rho|/d)^2`.
Combining with the bound `||R_g|| <= max_rho |c_rho|/d_rho` (conditional expectation reduces to convolution by `g`, then `C_g`) gives the exact identity
`||R_g|| = max_rho |c_rho| / d_rho = Lambda(g)`,
independent of `n'`. The ratio `Lambda(g)^2 / beta_{n'}(g)^2 = d^{n-1}` for a single irreducible component. The proof in the prior compact-group report evaluated only a single chain tensor with fixed intermediate indices and missed the coherent multiplicity `d^{n'-1}`.

## 3. Exact `D8` brute-force certificate (`COUNTEREXAMPLE`)

Let `D8 = {(t,k) : t in {0,1}, k in Z/4}` with multiplication `(t1,k1)(t2,k2) = ((t1+t2) mod 2, (k1 + (-1)^{t1} k2) mod 4)`, and let `rho(t,k) = R^k S^t` with `R = [[0,-1],[1,0]]`, `S = diag(1,-1)`. This is an exact 2D orthogonal real representation; `g = chi_2 = tr rho` is central, with values `2` (identity), `-2` (`r^2`), `0` (six other elements); mean `0`, variance `v=1`, `Gmax=2`, and Fourier coefficients `c=1` on `chi_2` and `0` on all four 1D irreps. Thus `Lambda = |c|/d = 1/2`, `Lambda^2 = 1/4`, `beta_n^2 = 1/2^{n+1}`.

`checks.py` enumerates every tuple in `D8^{n'}` for `n' = 2` (64 tuples, 8 modes) and `n' = 4` (4096 tuples, 32 modes) and computes `R_g phi_a(D)` for all `D in D8` in exact rational arithmetic. Results:

| `n'` | modes | single-mode norm^2 `beta_{n'}^2` | block size `d^{n'-1}` | coherent quotient `||R_g||^2` |
|---:|---:|---:|---:|---:|
| 2 | 8 | `1/8` (all 8) | 2 | `1/4` (all 4 outer pairs) |
| 4 | 32 | `1/32` (all 32) | 8 | `1/4` (all 4 outer pairs) |

For each fixed outer pair `(a_0,a_{n'})`, all intermediate modes have identical images; outputs for distinct outer pairs are orthogonal; the normalized coherent sum reaches quotient exactly `1/4 = Lambda^2`. This directly refutes `||R_g|| = beta_{n'}` at both `n'=2` and `n'=4`.

## 4. Exact posterior factor and counterexample to the cube bound

For the same `D8` character `chi_2` at legal `m=1/4` (`m Gmax = 1/2 < 1`), a line observation `g(sigma)` takes values `+2`, `-2`, `0` with conditional probabilities `(1+2m)/8 = 3/16`, `(1-2m)/8 = 1/16`, `6/8 = 3/4` under `tau=+1`, and swapped under `tau=-1`. Across `K` non-hit lines, the joint law is the mixture `(1/2)[q_+^{x K} + q_-^{x K}]`; for counts `(n_+, n_-, n_0)` with `n_+ + n_- + n_0 = K`,
`A = (1+2m)^{n_+}(1-2m)^{n_-}`, `B = (1-2m)^{n_+}(1+2m)^{n_-}`, `delta = (A-B)/(A+B)`, `P(config) = (1/2)(A+B)/8^K`.
The exact posterior factor `rho_K = E[delta^2]` is rational and strictly increasing in `K` by the martingale identity `E[(E[tau|Y_1..Y_K])^2] = E[(E[tau|Y_1..Y_{K-1}])^2] + E[Var(...)]`; moreover `rho_1 = m^2 v`.

Exact values at `m=1/4`: `rho_1 = 1/16 = 0.0625`, `rho_2 = 19/160 = 0.11875`, `rho_4 = 159053/734720 = 0.216481108449...`, `rho_8 = 79429921779019309/214738561342504960 = 0.369891282136...`, `rho_12 = 17814729174703476474243203929786055/36680187087169549907930222415577088 = 0.485677162234...`. Hence `rho_240 >= rho_8 > 1/8 = beta_4^2 / Lambda^2`.

Consider one hit direction-1 line in one time slice, `n'=4` inside links, and the normalized coherent sum `phi` of the 8 intermediate-index chain modes for fixed outer indices in `W_x`. The cube conditional expectation is `P_x phi = m delta_t (R_g phi)(D_l) phi_out`; because `D_l` is product Haar independent of `delta_t`, the squared operator norm on this sector is
`||P_x restricted to W_x||^2 >= m^2 Lambda^2 rho_K`.
In every legal 4D geometry `K = M^2 - n'^2 >= 16^2 - 4^2 = 240` (minimum at `b=2, n0=2, L0=8`, `M=16`, `n'=4`). Therefore at `K=240`:
`m^2 Lambda^2 rho_240 >= m^2 Lambda^2 rho_8 = (1/16)(1/4)(79429921779019309/214738561342504960) = 79429921779019309/13743267925920317440 = 0.005779... > 1/512 = 0.001953... = m^2 beta_4^2`.
So the claimed cube bound `||P_x restricted to W_x||^2 <= m^2 beta_{n'}(g)^2` is false, and the proof of the rate `1 - m^2 beta_{n'}(g)^2` is invalid. This does not by itself refute the global `BP_loc` inequality at rate `1 - m^2 beta_{n'}^2` (geometric hook redundancy might in principle recover a stronger global constant), so that global statement is recorded as `OPEN`, not claimed.

## 5. Corrected valid `BP_loc` theorem (`PROVED`, adopted and re-audited)

The valid certified class theorem is the exact-audit report's Theorem 3: for every compact group `G`, real central mean-zero `g` with `v > 0`, `0 < m Gmax < 1`, and every real gauge-invariant local `f` supported in a box of side at most `M/2`,
`E_{n'}(f) >= (1 - m^2 Lambda(g)^2 rho_K(g,m)) Var(f) >= (1 - m^2 Lambda(g)^2) Var(f)`,
equivalently `BP_loc(n', varpi)` with `varpi = 1 - m^2 Lambda(g)^2 rho_K(g,m) >= 1 - m^2 Lambda(g)^2` and contraction exponent `varpi n'^4/M^4`. Its proof uses the exact posterior-parity density, the exterior-sector orthogonality, the true operator norm `||R_g|| = Lambda(g)`, and `rho_K >= rho_1 = m^2 v >= m^2 Lambda^2`; it does not use the refuted `m^2 beta_{n'}^2` bound.

Consequences:
- Sign character (`d=1`, `Lambda=1`): `varpi = 1 - m^2 rho_K`; uniform `1 - m^2`. At `m=1/2` this is `3/4`, and the exact `K=2` value `rho_2=2/5` gives `9/10`; the phase erratum witness `m^2 rho_2 = 1/10 > 1/16 = m^4` is unchanged.
- `SU(2)` classes: every nontrivial irrep has `d_j >= 2`, so `Lambda^2 = max_j |c_j|^2 / d_j^2 <= v/4`; hence `BP_loc(n', 1 - m^2 v/4)`, uniform in `n'` (the `n'`-suppression in the withdrawn `v/2^{n'+1}` bound was an artifact of the single-mode norm). For `g = Tr_fund` (`v=1`, `Lambda=1/2`, `Gmax=2`): legal `m=1/4` gives `1 - (1/16)(1/4) = 63/64`; boundary limit `m -> 1/2` gives `1 - (1/4)(1/2)^2 = 15/16`.
- `D8/Q8/S3` 2D, `2T` fundamental: `Lambda=1/2`; legal `m=1/4` gives `63/64` uniform; `D8` geometry-specific `K=8` gives `1 - (1/16)(1/4) rho_8 = 13663838004141298131/13743267925920317440 = 0.994220448717...`, below the superseded wrong `1 - m^2 beta_4^2 = 511/512 = 0.998046875`; the valid uniform bound is `63/64 = 0.984375`.
- `SU(2)` adjoint (`v=1`, `Lambda=1/3`, `Gmax=3`): legal `m=1/6` gives `1 - (1/36)(1/9) = 323/324`.
- `U(1)` cosine (`v=1/2`, `Lambda=1/2`, `Gmax=1`): legal `m=1/2` gives `15/16`.

## 6. Legal-domain and rate audit against the prior compact-group table

The prior table quoted "rates at `m = 1/2, n' = 4`" for sign characters (`Gmax=1`, legal), `S3` standard 2D (`Gmax=2`), `D8` faithful 2D (`Gmax=2`), `Q8` 2D (`Gmax=2`), and `SU(2) Tr_fund` (`Gmax=2`). The last four rows have `m Gmax = 1`, where the density `1 +- m g` is nonnegative but not strictly positive; they are boundary, not interior legal parameters. Even reading them by limiting convention, the `beta`-based rates are wrong because the operator norm is `Lambda`. Corrected table at interior legal parameters:
- Sign `S3/D8/S4/Z2`: `Gmax=1`, `m=1/2` legal, `Lambda=1`, uniform `varpi=3/4`.
- `S3` standard 2D, `D8` 2D, `Q8` 2D, `2T` fundamental: `Gmax=2`, legal `m=1/4`, `Lambda=1/2`, uniform `varpi=63/64` (not `127/128` at boundary `m=1/2`).
- `SU(2) Tr_fund`: `Gmax=2`, legal `m=1/4`, uniform `varpi=63/64`; boundary limit `m -> 1/2` gives `15/16` (not `127/128` at `n'=4`, and not `511/512` at `n'=6`; `Lambda` is independent of `n'`).
- `SU(2)` adjoint: `Gmax=3`, legal `m=1/6`, uniform `varpi=323/324`.
- `U(1)` cosine: `Gmax=1`, legal `m=1/2`, uniform `varpi=15/16`.
- `Q8` mixed 2D + 1D character at `m=1/4`: `Gmax=3`, `Lambda=1` from the 1D component, uniform `varpi=15/16` (row unaffected; `15/16` is not the withdrawn sign-character value).

## 7. Adjudication of inherited campaign errata and status

The campaign verdict card records the following settled items alongside the new erratum:

1. **Phase-selection erratum (survives).** The inherited odd-matched-line cancellation and `||P_x phi||^2 <= m^4` are false; exact witness `1/10 > 1/16` at `M=4,n=2,m=1/2` (also `31/205, 5471/29930, 29/224`). Legal geometries have `K >= 240`. The `BP_loc(n',15/16)` citation is withdrawn; the sign rate `1-m^2 = 3/4` at `m=1/2` is valid.
2. **Gauge-compression two-block erratum (adopted).** `C_A^{min,full} = max(C_A^{min,gi}, 1/lambda_min^perp)` is false. Exact 1D `Z2` `4->2` counterexample: `A'^perp = W direct-sum K_g`, `Q=I, P=0, T_c != 0` on `W`, `W`-floor `2/3` (Haar) and `6/7` (weights `(3,1)`), gauge-invariant `C_B` floor `1`. Correct four-block criterion: `L^2(mu') = (U A'^c direct-sum H_perp) direct-sum (W direct-sum K_g)`, `A'^perp = W direct-sum K_g`; with `L'|_{A'^perp} = [[A,B],[B^T,C]]` in the `(W,K_g)` splitting, full-space H2 is equivalent to gauge-invariant H2 on `A'` plus `[[A - C_B^{-1} T_W, B],[B^T, C - C_A^{-1} I]] >= 0`. Direct statements `lambda_min^perp <= 1`, fixed-torus `limsup <= ((n'-1)/n')^3`, small-coupling optimized `lambda_min^perp = 1 - 3 beta_W^2/(8n') + O(beta_W^4)`, and the distinct single-link trial quotient `1 - 3 beta_W^2/(16n')` survive; the full-space floor corollaries resting on the two-block identity are withdrawn as stated. The displayed 2D `Z2` "full-space" `C_B^{min,full}(2)` values are gauge-invariant values (erratum).
3. **Zero-coupling sharp `BP`/`BP_loc` margin.** Single plaquette gives exactly `1+2/n` via the three link-base sites and anchor count `n'^3(n'+2)`, so the claimed `(1+1/n)^2` lower bound is false; `varpi=1` remains a valid non-sharp lower bound.
4. **Small-coupling finite-torus actual-Wilson H2 (adopted, `PROVED` finite volume).** At `beta_W=0`, product-Haar gaps with `C_A'=(n'+1)/(n'+2)`, `C_B'=3/2`; bounded-density operator-norm continuity gives `0<beta_W<beta_1` with both gauge-invariant and full-space H2; single-link `K_g` gives `C_A^{min,full}>1>C_A^{min,gi}`. No uniformity in torus or cube size, no all-beta/continuum/mass-gap claim.
5. **Separators (constrained pure-link class).** Deterministic common-mode compact-`G` model has `BP_loc(n',1)` at `eps=(n0/L0)^4`, `E'=0`, `Var=v>0`, `C_A=+infinity`, so `E+FVC+(H1)+RP/rank-one transfer+BP_loc(n',1)` does not imply `(H2)_diag`. Non-path real-class separator `C_A >= [(b^2-1)^2/b^4] m^2 v L0/n0` (`9/64 L0/n0` at `b=2,m=1/2,v=1`) survives; the corrected `Lambda` rate does not weaken the `C_A` conclusion. Actual-Wilson avoiding property: finite-beta isotropic temporal-spatial plaquette curvature coupling (full 4D Gibbs locality, non-rank-one transfer, coupled wrapping holonomy, no decoupled line-holonomy labels). This is a structural explanation, not an actual-Wilson theorem.
6. **Bridge status.** All actual-Wilson all-beta/all-tori `(H2)`, `(H2)_diag`, `(H1)`, `BP(n0,varpi)`, `BP_loc`, uniform `lambda_min^perp`/four-block `W-K_g` control, `(X_avg)`, `(BL)`, UV-wing `(GC*)`/`(CD-poly-W)`/`(SVG-W)`, `E`/`FVC`, mass gap, and Clay remain `OPEN`; no external source supplies an actual-Wilson bridge input.

## 8. Reproducibility

Run from the report directory: `python3 public_checks.py` (pure Python 3 standard library, exact `Fraction` arithmetic, deterministic). It prints the transcript in `public_checks.log`: **55 PASS, 0 FAIL**, exit 0.

- Section A (13 checks): `D8` group/representation, `chi_2` centrality, mean, variance, `Gmax`, 1D Fourier zeros, `c_2=1`, Parseval, `Lambda^2=1/4`, `beta_2^2=1/8`, `beta_4^2=1/32`, ratio `8`.
- Section B (10 checks): exact `R_g` brute force over `D8^2` (8 modes) and `D8^4` (32 modes); single-mode norms, identical images, coherent quotient `1/4`, outer-pair orthogonality, block sizes.
- Section C (13 checks): exact rational `rho_K` for `D8 chi_2`, `m=1/4` at `K=1,2,4,8,12`; monotonicity; `rho_8 > 1/8`; `rho_240 >= rho_8 > 1/8`; legal `m Gmax=1/2<1`; `m^2 Lambda^2 rho_8 = 79429921779019309/13743267925920317440 > 1/512 = m^2 beta_4^2`; legal geometry `K=240`, `n'=4 >= 4`.
- Section D (15 checks): legal-domain/rate audit, `Tr_fund` legal `m=1/4` `63/64`, boundary limit `15/16`, `127/128` overstatement `7/128`, `511/512` withdrawal, adjoint `323/324`, `U(1)` `15/16`, four boundary rows `m Gmax=1`, universal `Lambda^2 <= v/4`, operator-norm ratios.
- Section E (4 checks): sign `rho_2=2/5`, witness `1/10 > 1/16`, sign rates `3/4` and `9/10`, degenerate `rho_1=1/4`.

No external code or unlicensed material was copied. Inputs are the inherited layered phase-selection/separator line, the parallel exact-audit `Lambda`/`rho_K` theorem, the compact-group `beta_{n'}` claim audited here, the four-block compression repair line, and the finite-torus small-coupling H2 theorem; all are read-only internal credits. No actual-Wilson uniform or continuum theorem is claimed.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
