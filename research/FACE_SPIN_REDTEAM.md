# Dual face-spin red-team: exact spin-network weights and 2D testbed refutation

**Target:** Prove a uniform terminal-box six-spin-fusion KP norm at crossover or refute the route.
**Companions:** `checks.py` (pure Python 3 stdlib, deterministic), `checks.log` (109 PASS, 0 FAIL).
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`.

---

## 0. Verdict at a glance

1. **No a candidate result and no proof of the 4D target.** The actual 4D statements `(CF)`, `(UCA)`, `E`, and the mass gap remain `OPEN`.
2. **The report chain is refuted as written** by two exact counterexamples and two statement/quantifier gaps:
   - **Lemma 1.2 is false (`COUNTEREXAMPLE`, `PROVED`).** The exact character expansion of lattice gauge theory is a spin-network contraction of edge projectors with face traces; it is not the scalar product `prod_p a_{m_p} prod_e N_e(m)` in report (1.3). Counterexample A: the exact 2D 1x1 torus partition function is `e^{-beta} sum_m a_m/(m+1)`, not `sum_m a_m/(m+1)^2` (1.5) and not `e^{-beta} sum_m a_m` (1.3). Counterexample B: the exact six-face fundamental cube amplitude is `1/16`, while (1.3) gives `1` on every cube edge, an overcount by factor 16.
   - **The claimed exact 2D SU(2) torus uniform-in-beta testbed is false (`COUNTEREXAMPLE`, `PROVED`).** The exact 2D torus partition function is `Z_n = sum_m q_m^{n^2}` with `q_m = e^{-beta} a_m/(m+1)`. Its defect obeys `D_n(beta) = 1.5 log beta + O_n(1) -> infinity`; for `n=3` it crosses `2/137` at `beta ~ 2.7251056`. report's bounded sum `sum_m (a_m/(m+1)^2)^{n^2}` comes from a spurious `1/(m+1)` factor per face (`r_m = I_{m+1}/((m+1)I_1)` instead of the exact `s_m = I_{m+1}/I_1`).
   - **Definition bug in `(UCA)` (quantifier/vacuity).** `(UCA)` does not fix the reference measure/action or require a common translation-invariant polymer model on the `n_0` and `2n_0` tori. Literally, any terminal density admits a zero-polymer representation relative to itself (`theta_* = 0`), so `(UCA)` is vacuous and does not imply `E`. After adding a fixed reference, translation invariance and standard KP hypotheses, Lemma 3.1 survives as `PROVED-CONDITIONAL`.
   - **`(CF) => (UCA)` is missing a reference-smallness hypothesis (`PROOF SKETCH WITH GAPS`).** A bound on the connected remainder `W` alone cannot give a uniform polymer norm for the full terminal density if the single-plaquette reference is not itself KP-small. At the upper principal crossover scale `beta_eff = 2.2`, the exact single-plaquette activity `u = 0.740086` gives `20 e u = 40.235 >> 1`, the actual face-weight sum `sum_{m>=1} a_m/a_0 = 1.610927`, and even report's own test (3.5) fails for all `beta > 1.98335076`, inside the crossover window.
3. **Certified survivors (`PROVED`/`NUMERICAL` unless noted).** Lemma 1.1 character identities and tail bounds; defect derivative identity (1.6); exact block-RG covariance (1.7); fixed-`n` 4D large-beta divergence `D_n(beta) = 22.5 log beta + O_n(1)` (quoted from `E_LARGE_BETA_NOGO`, conditional on its Laplace lemma; arithmetic verified, consistent with exact 2D coefficient `1.5`); the 4D mean-field toy is internally consistent as an explicitly artificial toy (`0 <= D_n^MF <= 16 log zeta(n^4)`, `n=2` bound `2.44514282e-4 < 2/137`); the numerical value `beta_c ~ 1.98335076` for inequality (3.5) is correct for that particular test, though the test is noncanonical; `N_e(all m=1..6) = 5,15,34,65,111,175` indeed grows with spin, but `N_e` is not the exact dual weight.
4. **Bottom line for the lead.** Opening 7's target is not proved, and the report reduction `(CF)=>(UCA)=>E` cannot be cited as a valid reduction. The specific dual representation, 2D testbed, and 2D uniform bound are false; repairing the route requires a genuine spin-network/recoupling dual formulation (possibly signed, with 6j coefficients and amplitude bounds) and a repaired `(UCA)` with a fixed reference. Whether a repaired uniform terminal-box KP norm exists at the crossover remains `OPEN`.

---

## 1. Exact source claims audited

From `research/report.md`:

- Lemma 1.2, lines 88-107: (1.3) `Z_Lambda(beta) = e^{-beta|P|} sum_{m:P->N} (prod_p a_{m_p}) (prod_e N_e(m))`; (1.4) `N_e(m) = int prod_{p ni e} chi_{m_p}(g) dg = dim Inv(otimes_{p ni e} V_{m_p})`; 2D specialization (1.5) lines 99-102 `Z_n^{(2)} = sum_m (a_m/(m+1)^2)^{n^2} = sum_m p_m^{n^2}`; proof line 105 uses "an edge integral of two characters is `int chi_m chi_{m'} dg = delta_{mm'}/(m+1)`".
- Section 2.1, lines 135-159: "Exact 2D SU(2) torus", `D_n^{(2)} <= 4 log zeta(n^2)`, `D_3^{(2)} <= 4 log zeta(9) < 2/137` for all `beta > 0`.
- Definition `(UCA)`, line 196; Lemma 3.1, lines 203-214.
- `(CF)`, lines 227-234; claimed `(CF) => (UCA)` sketch line 234.
- Single-face activity test (3.5), lines 242-257; critical value `beta_c ~ 1.98335` line 257.
- Large-beta flat-connection arithmetic, lines 261-266.
- Status table, lines 285-290: Lemma 1.2 labelled `PROVED`; 2D toy labelled `PROVED`; `(3.5)` labelled `NUMERICAL`/`COUNTEREXAMPLE`.

---

## 2. Finding A (`COUNTEREXAMPLE`, `PROVED`): Lemma 1.2 and the exact dual face-spin formula are false

### 2.1 Why product-of-`N_e` is not the lattice gauge integral

Expanding the Wilson plaquette weight gives `w(U_p) = sum_m a_m chi_m(U_p)` with `chi_m(U_p) = Tr prod_{e in p} rho_m(U_e^{epsilon})`. The edge holonomy `U_e` appears inside the trace of a product of four representation matrices, not as a separate scalar character `chi_{m_p}(U_e)` per incident plaquette. Integrating `U_e` over the six incident plaquettes produces the projector onto invariants in `otimes_{p ni e} V_{m_p}`, an operator on that tensor product. The face traces contract these edge projectors around each plaquette and each lattice vertex, producing a spin-network evaluation. The rank of the edge projector is `N_e = dim Inv(otimes_{p ni e} V_{m_p})`, but the network evaluation is not the product of the ranks. report's (1.3) replaces the spin network by `prod_e N_e(m)`, which is not exact.

Equivalently, their proof line 105 uses `int chi_m chi_{m'} dg = delta_{mm'}/(m+1)`; for SU(2) irreducible characters the correct orthonormality is `int chi_m chi_{m'} dg = delta_{mm'}`. The edge integral in a lattice plaquette network is not a product of two scalar characters at all.

### 2.2 Counterexample A: exact 2D 1x1 torus

For the 1x1 2D torus, two edges `U,V` and one plaquette with holonomy `[U,V] = U V U^{-1} V^{-1}`:

```
Z_1^{exact}(beta) = e^{-beta} int int e^{beta cos theta([U,V])} dU dV
                  = e^{-beta} sum_m a_m(beta) * int chi_m([U,V]) dU dV
                  = e^{-beta} sum_m a_m(beta)/(m+1),
```

using `int chi_m(g h g^{-1} h^{-1}) dg dh = 1/(m+1)` (Schur orthogonality: `int dg rho(ghg^{-1}) = (Tr rho(h)/d) I`, then `int chi_m(h)^2 dh = 1`, giving `1/d_m`).

Three predictions for `Z_1` disagree:

| formula | value | small-beta series through `beta^4` (`checks.py` §3, exact `Fraction`) |
|---|---|---|
| exact 2D torus | `e^{-beta} sum_m a_m/(m+1)` | `1, -3/4, 5/12, -35/192, 21/320` |
| report (1.5) | `sum_m a_m/(m+1)^2` | `1, 1/8, 5/36, 3/256, 89/14400` |
| report (1.3) with `N_e = delta_{mm'}` | `e^{-beta} sum_m a_m` | `1, -1/2, 1/4, -5/48, 7/192` |

The exact derivative at `beta = 0` is `-3/4` (mean action per plaquette at infinite coupling on the 1x1 torus). The (1.5) toy has derivative `+1/8` as printed; restoring the omitted global `e^{-beta}` prefactor would give derivative `-7/8`, still not `-3/4`. The (1.3) formula gives `-1/2`. Thus (1.3) and (1.5) are also mutually inconsistent in 2D: in 2D regular tori, `N_e(m,m') = dim Inv(V_m otimes V_{m'}) = delta_{mm'}` gives `prod_e N_e = 1` and (1.3) yields `e^{-beta n^2} sum_m a_m^{n^2}`, not `sum_m p_m^{n^2}`.

The check in report `checks.py` §6 ("2D Z1 sum identity") verifies only `sum p_m = sum a_m/(m+1)^2`, an algebraic identity between two expressions of the toy, not the gauge integral. It cannot detect the error.

### 2.3 Counterexample B: elementary six-face cube

Take a 3D cube boundary of six square faces, twelve edges, eight vertices, with all six faces carrying the fundamental representation `m=1` (spin 1/2) and all external faces trivial (`m=0`). The exact amplitude is

```
A_cube = int_{SU(2)^{12}} prod_{6 faces} chi_{1/2}(U_p) dU_e.
```

Using `int U_{ab} U^{-1}_{cd} dU = (1/2) delta_{ad} delta_{bc}` and consistent boundary orientations, the 48 index contractions form 8 closed index loops, giving `2^8 / 2^12 = 1/16` (`checks.py` §4). This agrees with the exact spin-1/2 cube amplitude `1/16` quoted in `MULTIPLAQUET_SC.md` §5.2.

report's (1.3) instead assigns `N_e(1,1,0,0,0,0) = dim Inv(V_{1/2} otimes V_{1/2}) = 1` to each of the 12 cube edges (and `1` to all other edges), for a total amplitude `1`: an overcount by factor 16. In 4D the same cube boundary (using three of four directions) occurs in the torus sum, so (1.3) already fails at the leading closed-surface contribution.

### 2.4 Consequence for the face-spin "positive gas"

The six-spin edge incidence count (six plaquettes per edge in 4D) is real, and `N_e = dim Inv(otimes_{p ni e} V_{m_p})` is a nonnegative integer (`N_e(all m=1..6) = 5,15,34,65,111,175`; `N_e(1^5,2)=0` by parity). But `N_e` is the rank of an edge projector, not a scalar face-spin vertex weight. The actual expansion is a spin network built from edge projectors and face traces; its weights are not the positive product `prod_p a_{m_p} prod_e N_e` and termwise positivity is not established. This also aligns with an earlier working report (no local nonnegative loop/random-cluster gas for Wilson) and with the `(G1)` gap (bounds on general spin-network amplitudes) recorded in `MULTIPLAQUET_SC.md` §5.2.

---

## 3. Finding B (`COUNTEREXAMPLE`, `PROVED`): exact 2D SU(2) torus and failure of the uniform testbed

### 3.1 Exact 2D torus formula

For Wilson action on an `n x n` 2D torus, the exact character/transfer-matrix solution (genus-1 Migdal torus formula; equivalently diagonalizing the convolution kernel in the spatial holonomy character basis) is

```
Z_n^{(2),exact}(beta) = sum_{m>=0} q_m(beta)^{n^2},
q_m(beta) = e^{-beta} a_m(beta)/(m+1) = (2/beta) e^{-beta} I_{m+1}(beta).
```

For `n=1` this reduces to the exact integral in §2.2. Writing `s_m = q_m/q_0 = I_{m+1}/I_1 in [0,1]` gives `Z_n = q_0^{n^2} S_n`, `S_n = sum_m s_m^{n^2}`, and

```
D_n^{(2),exact}(beta) = 4 log S_n - log S_{2n} >= 0.
```

As `beta -> infinity`, `s_m -> 1` for `m << sqrt(beta)`, so `S_n ~ sqrt(beta)` and `D_n = 1.5 log beta + O_n(1) -> infinity`. This matches the exact 2D coefficient `1.5 = (d-1)(2^d-1)/2` at `d=2` and the Migdal formula quoted in `research/E_LARGE_BETA_NOGO.md` (2.8) and its checks.

report instead uses `p_m = a_m/(m+1)^2`, hence `p_m/p_0 = s_m/(m+1)`: one spurious `1/(m+1)` factor per face (`(m+1)^2` instead of `(m+1)`). That artificially suppresses every mode by `1/(m+1)`, turning `s_m -> 1` into `1/(m+1)` and producing the false `S_n <= zeta(n^2)` bound and false uniform-in-beta result `D_3 <= 4 log zeta(9) = 0.00802551 < 2/137`.

### 3.2 Numeric refutation and table

From `checks.py` §2 (`NUMERICAL`; `M=260` Bessel modes, double precision):

| beta | exact `D_1` | exact `D_2` | exact `D_3` | report toy `D_3` |
|---:|---:|---:|---:|---:|
| 0.5 | 0.505051 | 9.37044e-4 | 2.71615e-8 | 5.305e-11 |
| 1.0 | 0.99904 | 0.0133013 | 1.06442e-5 | 2.07895e-8 |
| 2.0 | 1.86036 | 0.139592 | 2.14534e-3 | 4.19113e-6 |
| 4.0 | 3.00304 | 0.733498 | 0.0917447 | 1.80770e-4 |
| 8.0 | 4.17711 | 1.82513 | 0.644681 | 1.30034e-3 |
| 16.0 | 5.31365 | 3.02413 | 1.67472 | 3.29053e-3 |
| 32.0 | 6.41969 | 4.19120 | 2.84793 | 5.15306e-3 |
| 64.0 | 7.50485 | 5.32105 | 4.00834 | 6.43210e-3 |
| 128.0 | 8.57589 | 6.42345 | 5.13736 | 7.18437e-3 |

- Exact `D_3` crosses `2/137 = 0.0145985` at `beta ~ 2.72510560` (bisection in `checks.py` §2) and keeps growing. The 2D uniform-in-beta claim is false already at `n=3`; `n=1,2` fail at much smaller `beta` (at `beta=2`, `D_1=1.86`, `D_2=0.14`).
- Increments `D_n(4 beta) - D_n(beta)` for `n=3` are `2.289428` (32 to 128) and `2.187837` (128 to 512), approaching `1.5 log 4 = 2.079442`; this verifies the `1.5 log beta` slope numerically.
- report's toy `D_3` saturates toward `4 log zeta(9) - log zeta(36)`, bounded by `0.00803`, exactly the artifact of the spurious `1/(m+1)` per mode.

Thus the "two exact positive character-RG testbeds where the E analogue holds uniformly in beta" collapse to one artificial 4D mean-field toy (§5.4) plus one false exact-2D claim. The exact 2D Wilson torus is itself a solvable counterexample to uniform-in-beta `D` bounds.

---

## 4. Finding C (quantifier and definition bugs): `(UCA)` vacuity and the `(CF)=>(UCA)` gap

### 4.1 `(UCA)` as stated is vacuous and does not imply `E`

The definition at report line 196 says the terminal density on the `n_0` and `2n_0` tori "admits a polymer representation with activities `w_*(P)`" bounded by `theta_* <= a/2`, but does not fix:

1. the reference action/measure (a single reference independent of `N` and of the torus side),
2. translation invariance / compatibility of the polymer model on the `n_0` and `2n_0` tori,
3. the usual KP hypotheses on polymer degree/range and the normalization convention (empty polymer weight 1).

Under the literal wording, take the reference equal to the terminal density itself on each torus and the empty polymer collection only: then `w_* = 0`, `theta_* = 0`, and `(UCA)` holds for every sequence of terminal densities, including sequences with `D_N` unbounded. Hence literal `(UCA)` does not imply `E`, and Lemma 3.1's proof cannot be formal. With the repaired definition (one fixed translation-invariant reference/action on both tori, standard polymer partition function, same `(a, theta_*)` for all `N`), the KP wrapping estimate `|D| <= 17 C n_0^4 e^{-c a n_0}` and Lemma 3.1 survive as `PROVED-CONDITIONAL`.

There is also a minor domain point: `n_0 = ell_0/a_*` must be an integer with `ell_0` divisible by `a_* = L^{m_*}`; this is satisfiable since `ell_0` is free in `2 M_B N`, but the definition should state it explicitly.

### 4.2 `(CF) => (UCA)` needs a reference-smallness bound

The sketch at line 234 expands in the connected multi-plaquette remainder `W^{(N)}` around a single-plaquette reference `V_0` and claims `||W^{(N)}||_{KP,a} <= theta_W` small is the only missing input. This is insufficient: if the reference `V_0` is not itself in a convergent KP class (or its defect `D(V_0)` is not small), bounding `W` alone gives no `(UCA)` bound on the full terminal density. Quantitatively, at the upper principal crossover scale `beta_eff = 2.2` (see an earlier working report §1 and `MULTIPLAQUET_SC` §5-6):

- exact single-plaquette activity `u = Z_p - 1 = 0.740086`, so the necessary plaquette-KP inequality `20 e u <= 1` fails by `20 e u = 40.235`;
- actual face-weight sum `sum_{m>=1} a_m/a_0 = x = 1.610927` (at `beta=2.2`), so any face-level test using actual character weights fails far below the crossover (naive `sum_m a_m/a_0 <= 1/e` already fails for `beta > 0.636227`);
- report's own test (3.5), using `r_m = p_m/p_0 = s_m/(m+1)`, has margin `-0.080988` at `beta=2.2` and fails for all `beta > 1.98335076`, which lies inside the principal crossover window `[1, 2.2]`;
- the natural cardinality-1 KP test on `r_m`, `sum_{m>=1} r_m <= 1/e`, has threshold `beta ~ 2.793670`, but this is a test on the wrong normalized weights `r_m`; using the actual `a_m/a_0` it fails by `0.636227`.

Hence even after fixing Lemma 1.2, a bound on `W` around the bare single-plaquette reference cannot yield `(UCA)` at the upper crossover scale. Either the reference is RG-evolved and must itself be constructed (which is the unproved content), or `(CF)` must be restated to include a reference-defect/reference-KP hypothesis. As written the implication stays `PROOF SKETCH WITH GAPS` and cannot be closed by bounding `W` alone. The sentence at line 234 claiming `(CF)` holds trivially for the exact 2D torus is also false because exact 2D has unbounded `D_n` (§3).

---

## 5. Certified survivors and audit of remaining claims

### 5.1 Lemma 1.1 (`PROVED`)

The SU(2) character coefficients `a_m = I_m - I_{m+2} = 2(m+1) I_{m+1}/beta > 0`, the tail bound `a_m <= a_0 (beta/2)^m/m!`, and `r_m = p_m/p_0 = I_{m+1}/((m+1) I_1) <= 1/(m+1)` are correct. Independent checks at `beta in {0.35,1,2,5,16,32,80}` agree to machine precision (`checks.py` §1; recurrence residual `<1e-9`, tail bound and `r_m` bound all pass). Note only that `r_m` is the normalized weight of the artificial `p_m`, not of the exact 2D or 4D measure.

### 5.2 Defect identities (`PROVED`)

- `dD_n/dbeta = 96 n^4 (u_{2n} - u_n)` with `u_n = 6^{-1} n^{-4} <S_W>_n` is correct: `d/dbeta log Z_n = -6 n^4 u_n`, `|P_{2n}| = 16 |P_n|`, giving `16(-6 n^4 u_n) + 6(16 n^4) u_{2n} = 96 n^4 (u_{2n}-u_n)`.
- Exact block covariance `D(A_c; n) = D(A_f; b n)` for a product-Haar pushforward with block factor `b` is an algebraic identity and is correct. The factor `16` cancels consistently because `(2^4) = 16`.

### 5.3 Fixed-`n` large-beta obstruction (`PROVED-CONDITIONAL` via `E_LARGE_BETA_NOGO`)

`D_n(beta) = 22.5 log beta + O_n(1) -> +infinity` at fixed lattice side `n`. The flat-stratum dimension count `K_d(V) = 3(d-1)V + 1 - d` gives `K_2(V)=3V-1`, `K_4(V)=9V-3`; the resulting coefficients `1.5` in 2D and `22.5` in 4D are rechecked in `checks.py` §6. This is conditional on the standard Laplace lemma of `E_LARGE_BETA_NOGO` (itself labelled `PROVED-CONDITIONAL`). Our exact 2D formula independently confirms the 2D `1.5 log beta` coefficient. The 4D large-beta obstruction survives and rules out any bare-coupling uniform-in-beta `(UCA)` at fixed `n`.

### 5.4 4D mean-field toy (`PROVED` in the toy; `NUMERICAL`)

Define `Z_n^MF = sum_m p_m^{n^4}`, `p_m = a_m/(m+1)^2`, `S_n = sum_m r_m^{n^4}`. Then `D_n^MF = 16 log S_n - log S_{2n}`; positivity `S_n^{16} >= S_{2n}` gives `D_n^MF >= 0`, and `r_m <= 1/(m+1)` gives `S_n <= zeta(n^4)`, hence `0 <= D_n^MF <= 16 log zeta(n^4)`. At `n=2`, `16 log zeta(16) = 2.44514282e-4 < 2/137` for all `beta`. The RG map `p_m -> p_m^{16}` satisfies `D_n^MF(p^{16}) = D_{2n}^MF(p)`. These checks pass (`checks.py` §7). The model is an explicitly artificial toy: it has no six-spin fusion, no gauge measure, and its bounded defect is produced by hand; it does not support the exact-2D claim or any 4D conclusion.

### 5.5 The `(3.5)` activity test and `beta_c ~ 1.98335` (`NUMERICAL`; noncanonical)

The arithmetic of report's inequality `exists a>0: sum_{m>=1} r_m e^{a m} <= a` is reproducible: margin `+1.623083` at `beta=0.35`, `+0.601667` at `1.0`, `+0.233636` at `1.5`, `-0.006658` at `2.0`, `-0.080988` at `2.2`; the root is `beta_c = 1.98335076...` (`checks.py` §5). However this is not a necessary KP criterion: it penalizes spin `m` by `e^{a m}` although a single face is one polymer of cardinality `|P|=1`. The natural cardinality test on `r_m` is `sum r_m <= 1/e` (threshold `2.793670`); using the actual face weights `a_m/a_0 = (m+1) r_m` gives threshold `0.636227`; the plaquette KP ceiling `20 e u = 1` gives `0.3824365964` (`MULTIPLAQUET_SC`, reproduced in `checks.py`). All versions agree there is no beta-uniform single-face bound, but `1.98335` is an artifact of a particular noncanonical test, not a sharp polymer threshold. At the principal crossover `beta=2.2` all of them fail except the natural `r_m` test on the wrong weights, and the actual single-plaquette `u` and `x` values are `O(1)` far outside KP.

### 5.6 `N_e` table (`PROVED` as tensor-product dimensions)

`N_e(all m=1..6) = 5,15,34,65,111,175`; `N_e(1^5,2)=0` (odd parity), `N_e(1^5,3)=4`, `N_e(2,2,1,1,1,1)=6`. Growth with spin is real, but it is growth of edge-projector ranks, not of scalar exact face-spin weights (§2.3-2.4).

---

## 6. Relation to recent results and Opening 7 guidance

- an earlier working report (`CROSSOVER_VORTEX`): at the principal crossover `beta_N -> infinity` while `beta_eff = O(1)`, and every fixed strong-coupling/Peierls/character/Poisson window fails. Our findings sharpen this for the face-spin route: the actual single-plaquette activity `u=0.740` and face-character sum `x=1.611` at `beta=2.2` exceed the exact plaquette KP ceiling `beta_KP=0.3824366` and the actual-weight threshold `0.6362`; no bare single-face polymer expansion reaches the crossover.
- `MULTIPLAQUET_SC` §5.2: the exact cube amplitude `1/16` is an existing external witness against the product-of-`N_e` formula; the `(G1)` amplitude gap is also the missing input for any attempt to bound the true spin-network weights by a positive majorant.
- `E_LARGE_BETA_NOGO`: the large-beta `22.5 log beta` (4D) and `1.5 log beta` (2D) coefficients survive; the exact 2D Wilson torus is itself a UV-unbounded testbed, contradicting the report 2D claim.
- an earlier working report, an earlier working report, an earlier working report: independent evidence that controlled cluster/series expansions fail near `beta_eff ~ 0.1-2.2`; combined with an earlier working report (no local nonnegative loop/random-cluster gas) there is currently no positive local polymer representation of the Wilson face-spin model at the crossover.
- Consequence for Opening 7:
  - `P1` (prove `(CF)` at crossover via fusion/polymer bounds) cannot start from report Lemma 1.2 or its 2D/mean-field tests; the exact dual object is a spin network with edge projectors and face traces, so any polymer bound must control spin-network amplitudes (not just ranks `N_e`) and cannot use termwise positivity of `prod N_e`.
  - `P2` (improved positive 4D dual face-spin representation with uniform defect control) must first correct the cube amplitude and the 2D normalization; whether a genuinely positive local dual representation exists is `OPEN`.
  - The red-team verdict is: the report reduction is refuted as written; a repaired route remains `OPEN`, with the target uniform terminal-box six-spin-fusion KP norm unresolved.

---

## 7. Status table

| Item | Result | Label |
|---|---|---|
| Lemma 1.1 character identities/tail bounds | verified analytic + numeric | `PROVED` |
| Lemma 1.2 formula (1.3) product of `N_e` | false; cube amplitude `1/16` vs `1` | `COUNTEREXAMPLE` |
| Lemma 1.2 formula (1.5) exact 2D torus | false; exact `Z_n = sum q_m^{n^2}`, `q_m=e^{-beta}a_m/(m+1)` | `COUNTEREXAMPLE` |
| report 2D uniform bound `D_3 <= 4 log zeta(9)` all beta | false; exact `D_3 -> infinity`, crosses `2/137` at `beta ~ 2.7251` | `COUNTEREXAMPLE` |
| Literal `(UCA)` => `E` | vacuous without fixed reference; repaired version conditional on KP | quantifier bug / `PROVED-CONDITIONAL` after repair |
| `(CF)` => `(UCA)` | missing reference-smallness; fails at `beta=2.2` around bare single-face reference | `PROOF SKETCH WITH GAPS` |
| `dD/dbeta = 96n^4(u_{2n}-u_n)`, RG covariance | algebraically correct | `PROVED` |
| Fixed-`n` large-beta `D_n = 22.5 log beta + O(1)` | arithmetic rechecked; conditional on Laplace lemma | `PROVED-CONDITIONAL` |
| 4D mean-field toy `0 <= D_n^MF <= 16 log zeta(n^4)` | correct as artificial toy | `PROVED` in toy / `NUMERICAL` |
| `(3.5)` root `beta_c ~ 1.98335` | arithmetic correct for that test; noncanonical, stronger/weaker tests vary | `NUMERICAL` |
| `N_e` growth | `5,15,34,65,111,175` for equal `m=1..6`; rank grows | `PROVED` |
| Actual 4D uniform terminal-box six-spin-fusion KP norm `(CF)/(UCA)` | no proof; report chain invalid | `OPEN` |

---

## 8. Reproduction and limits

Reproduce the checks with the accompanying script:

```sh
python3 checks.py > checks.log
```

`checks.py` is pure Python 3 stdlib and deterministic. It prints 109 `PASS`, 0 `FAIL` in about 36 s on the author host. `checks.log` contains the complete output (character identities, exact 2D tables and thresholds, exact small-beta `Fraction` series, cube index-loop contraction, activity thresholds, `K_d` arithmetic, mean-field toy, exact `S_n` sanity check).

**Limits.** No 4D SU(2) Yang-Mills estimate, no proof or disproof of `E`, `(UCA)`, `(CF)`, or the mass gap is claimed. The 2D exact formula is the standard genus-1 lattice Wilson/Migdal transfer-matrix solution; numerical tables are double precision and not interval-certified. The cube amplitude `1/16` is exact over SU(2) Haar (and matches `MULTIPLAQUET_SC`); the finite-mode truncations are checked for convergence in the log. The large-beta 4D assertion is quoted conditional from `E_LARGE_BETA_NOGO`. All statements about the actual crossover remain `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
