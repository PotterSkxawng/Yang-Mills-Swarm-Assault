# Step invariance of block-spin second-moment constants: exact rational, spectral, and source-line certificates

## Integrator card

- **Exact claims and labels:**
  1. `PROVED` (exact rational computation): in the periodic one-dimensional quartic block-spin hierarchy `S(phi)=sum_i [1/2 (phi_{i+1}-phi_i)^2 + (1/4) phi_i^4]`, `L=2`, `lambda=1`, four coarse sites, the one-loop second-moment coefficients are exactly
     `b_0 = 17/72`, `b_1 = 3624365/3258288`, `b_2 = 1362750495/305166356`,
     with exact rows `Pi_j = [-323/288, 0, 17/288, 0]`, `[-19503169/6516576, -6089/53856, 2180567/6516576, -6089/53856]`, `[-47693570117/4272328984, -40011879/99356488, 181609101/137817064, -40011879/99356488]`. Hence `b_1-b_0 = 2855047/3258288 > 7/8`, `b_2-b_1 = 626258325505/186761809872 > 3`, `b_1/b_0 > 4`, `b_2/b_1 > 4`.
  2. `PROVED` (exact spectral/PSD certificates): every restricted Hessian `A=Z^T K(0) Z` used in the computation is positive definite by exact LDL/Sylvester pivots and by exact Sturm sequences (all distinct roots positive; repeated eigenvalues arise from block translation symmetry and are counted via the square-free part). The unrestricted periodic Hessian `K(0)` is singular with the constant zero mode, as expected.
  3. `COUNTEREXAMPLE` (model class only): a single fixed Hamiltonian with iterated block averaging does not force step invariance of the second-moment coefficients: `b_0 != b_1 != b_2`, and the discrepancy is not removed by pure field-rescaling factors `2^(-2m)` or by changing block-average normalization. Exact values confirm the seed floating-point hint (`b_0 ~ 0.236110922647`, `b_1 ~ 1.112350097476`) to rationals; the differences `~1.8e-7` and `~2.5e-6` are consistent with the seed's `h=2e-3` finite differences.
  4. `PROVED` (source-text locators): the audited Smith TeX snapshot (`sec03.tex`, SHA-256 `513bc045c79119860537e0510b38d0267fb1f45a98c001970b0c36ad8fbb5142`) states `b_j = c[log Z^(j)]` in units of step `j+1` (line 1339), step-uniformity of Balaban's structural constants (line 126), and rescaling invariance of `c` (lines 1323-1324), and contains no printed assertion `b_j = b`; the Lean definitions `PiZ`, `bcoef` are step-indexed and `TorusData.PT` has no cross-step equality; Balaban's UV3 eq. (61) `log Z^(k)` and eq. (63) operator `C* A_k C` are step-indexed with no `A_k = A_0` statement. A human page-image check of `Delta^(k)` remains `OPEN`.
  5. `PROVED-CONDITIONAL` (unchanged premise frontier): adding the explicit unit-lattice homogeneity premise that `Delta^(k)` is the same rooted functional at every step implies `b_j = b = A_L` and the prior all-window lower bound; this model does not discharge that premise for actual Balaban operators.
- **Scope:** one-dimensional scalar quartic block-spin hierarchy, exact rational linear algebra, exact spectral certificates, and read-only source-text locators. This is not Balaban's actual infinite-volume operator, not a 4D SU(2) Wilson theorem, and gives no Clay or mass-gap conclusion.
- **Constants:** `L=2`, `lambda=1`, `Mc=4` coarse sites; depths `j=0,1,2` with fine sizes `n=8,16,32` and block sizes `B=2,4,8`; `b_0=17/72=0.236111...`, `b_1=3624365/3258288=1.112352...`, `b_2=1362750495/305166356=4.465598...`; `det(A_next)=1152, 2973696, 10663493632`; exact gaps `b_1-b_0=2855047/3258288`, `b_2-b_1=626258325505/186761809872`.
- **Files:** `REPORT.md`, `certify_step_invariance.py`, `certify.log` (60 PASS / 0 FAIL, pure Python 3 standard library, deterministic, about 1 minute).
- **One-line public summary:** Exact rational and spectral certificates for a block-spin hierarchy give strictly increasing step-dependent second-moment constants while source-line locks show `b_j = b` is still an unprinted homogeneity premise.
- **Opening exploited:** the prior finite-box second-moment certificate and its step-invariance premise frontier, the unfinished floating-point 1D quartic block-spin hint, and the Smith/Balaban step-indexed definitions around `(B3)(c)`, `lem:secondmoment`, `prop:twoloop`, `PiZ`/`bcoef`/`bj_eq`/`rescale`/`TorusData.PT`, and UV3 eqs. (61)/(63).
- **Ledger item moved:** step invariance of Balaban `(B3)(c)`/Smith second-moment constants. The floating-point model hint is replaced by an exact, spectral-certified model-class counterexample with corruption controls; the source verdict is sharpened to an exact premise frontier (`Delta^(k)` unit-lattice homogeneity), with actual-Wilson status still `OPEN`.

## 1. Model and exact definition

Work on a periodic one-dimensional chain of `n = Mc * B` sites, with `Mc=4` coarse sites, block size `B=L^(j+1)` at depth `j`, and `L=2`, `lambda=1`. The fixed Hamiltonian is

`S(phi) = sum_i [ (1/2)(phi_{i+1}-phi_i)^2 + (lambda/4) phi_i^4 ]`.

For depth `j`, let `M^j` denote block averaging on blocks of size `L^j`; `ker M^0 = {0}` and `ker M^(j+1)` is the zero-block-sum subspace for blocks of size `B`. Given a coarse field `W` on the `Mc` coarse sites, let `phi_j(W)` be the minimizer of `S` subject to the block averages `M^(j+1) phi = W`, and let `K(phi) = nabla^2 S(phi)` be the Hessian (diagonal `2 + 3 lambda phi_i^2`, off-diagonal `-1`). The one-loop Gaussian factor is

`log Z^(j)(W) = (1/2) log det( K(phi_j(W)) | ker M^j ) - (1/2) log det( K(phi_j(W)) | ker M^(j+1) ) + const`,

where restricting to `ker M^0 = {0}` gives the empty determinant `0`. This is the one-step Gaussian factor for the fluctuation ratio between block sizes `L^j` and `L^(j+1)`, expressed on the coarse lattice of step `j+1`. The second-moment coefficient is the one-dimensional analogue of Smith's `beta[Psi] = sum_x Pi_12(x) x_1 x_2`:

`b_j = sum_{x=0}^{Mc-1} ( d^2 log Z^(j) / dW_0 dW_x |_{W=0} ) * d(x)^2`, with `d(x)=0,1,2,-1` for `x=0,1,2,3`.

Because `S` is even and strictly convex (`lambda>0`), `phi_j(0)=0` is the unique minimizer at `W=0`.

## 2. Exact second-derivative formula

Let `K=K(0)`, let `P` map coarse `W` to the piecewise-constant fine field on each block of size `B` (so `M^(j+1) P = I`), and let `Z` be any integer basis of `ker M^(j+1)` with `d` columns. Write `phi_j(W) = P W + Z y(W)`; stationarity is `Z^T grad S(PW+Zy) = 0`. Differentiating at `W=0` gives the linear response

`v_x := d phi_j / dW_x |_{W=0} = P e_x + Z (Z^T K Z)^(-1) (-Z^T K P e_x)`.

Since `phi_j(0)=0`, the first derivative of `K(phi_j(W))` with respect to `W` vanishes, and

`d^2 K_{ii} / dW_a dW_b |_{W=0} = 6 lambda v_a(i) v_b(i)`.

For a subspace `Z` with `A=Z^T K Z`, the linear term `A'` vanishes at `W=0`, so

`d^2 / dW_a dW_b [(1/2) log det A(phi_j(W))] |_{W=0} = (1/2) Tr( A^(-1) Z^T diag(6 lambda v_a v_b) Z )`.

Taking the difference between `Z` spanning `ker M^(j+1)` and `Z` spanning `ker M^j` (empty for `j=0`) yields every row entry. All matrices `A` and `Z^T K P` are integer; `A^(-1)` is computed by exact fraction-free Montante/Bareiss elimination, with `A * (det A A^(-1)) = (det A) I` verified exactly at every depth. No floating point enters the exact values.

## 3. Exact certified table

| depth `j` | fine `n` | block `B` | exact row `Pi_j` | exact `b_j` | 60-digit enclosure |
|---|---|---|---|---|---|
| 0 | 8 | 2 | `[-323/288, 0, 17/288, 0]` | `17/72` | `[0.236111111111111111111111111111111111111111111111111111111111, 0.236111111111111111111111111111111111111111111111111111111112]` |
| 1 | 16 | 4 | `[-19503169/6516576, -6089/53856, 2180567/6516576, -6089/53856]` | `3624365/3258288` | `[1.112352560608515883187735399694563525385110217390236836031682, 1.112352560608515883187735399694563525385110217390236836031683]` |
| 2 | 32 | 8 | `[-47693570117/4272328984, -40011879/99356488, 181609101/137817064, -40011879/99356488]` | `1362750495/305166356` | `[4.465598740511224638406731835143714204196218799427548953004504, 4.465598740511224638406731835143714204196218799427548953004505]` |

Exact comparisons certified in the log:

- `b_1 - b_0 = 2855047/3258288 = 0.8762414494974047... > 7/8`.
- `b_2 - b_1 = 626258325505/186761809872 = 3.3532461799027087... > 3`.
- `b_1 / b_0 = 4.7111402566948907... > 4`, `b_2 / b_1 = 4.0145533877031803... > 4`.
- Row reflection symmetry `row[1] = row[3]` holds exactly at all three depths; `b_j` recomputed from `sum_x row[x] d(x)^2` matches the stored fraction exactly.

## 4. Spectral and positivity certificates

For every non-empty restricted Hessian `A` (`4x4` at depth 0; `8x8` and `12x12` at depth 1; `24x24` and `28x28` at depth 2):

- exact LDL/Sylvester pivots are all strictly positive (`PASS depth*_A*_PD_exact_LDL`); the Schur pivots are rational and no sign tolerance is used;
- exact Sturm sequences on the characteristic polynomial count all distinct real roots as positive. Because block translation gives repeated eigenvalues (`gcd` degree `1,3,3,9,7` for the five matrices), the Sturm sequence is run on the square-free part; its positive-root count equals `dim(A) - deg(gcd(p,p'))` at every depth (`3=4-1`, `5=8-3`, `9=12-3`, `15=24-9`, `21=28-7`);
- the full periodic Hessian `K(0)` has exact determinant `0` and fails exact LDL positivity because of the constant zero mode; positivity holds precisely on the zero-block-sum subspaces used in the block-spin factor.

## 5. Model-class meaning and relation to the seed

The table gives an exact single-Hamiltonian counterexample to the statement that one fixed Hamiltonian plus iterated block averaging forces step-invariant second-moment constants `b_j`. All three depths use the same action, same `lambda=1`, same `L=2`, and same coarse torus size `Mc=4`; after expressing each step in the units of step `j+1`, `b_j` still grows strongly with `j`. Pure field-rescaling factors `2^(-2m)` (`m=1,2,3`) do not identify `b_1` with `b_0`, and switching the block constraint from average to sum also leaves a non-invariant sequence.

This is strictly stronger than the earlier abstract separator built by scaling one projector `pi_j = b_j pi`: here the step-dependent kernels all come from a single microscopic Hamiltonian and real block maps. The exact values agree with the seed floating-point table to `2.5e-6`, so the seed finding survives rational certification; the tiny differences are explained by its `h=2e-3` finite differences.

The scope limit is load-bearing: this is a one-dimensional scalar model, not Balaban's 4D gauge-covariant operator `Delta^(k)`. It shows that the printed kernel hypotheses (positivity, locality, gauge invariance type, step bounds) plus a single Hamiltonian do not by themselves imply `b_j=b`; it does not show that Balaban's actual `Delta^(k)` fails to be homogeneous. In four dimensions the dimension-4 rescaling identity `L^((d-4)m)=1` remains special and is not contradicted here.

## 6. Line-level source audit

Read-only source checks in the certificate:

| source | locator / content | verdict |
|---|---|---|
| Smith `sec03.tex` (SHA-256 locked) | line 126: constants "none depends on the step, the depth, the torus or the couplings" | structural constants step-uniform; not a statement about `b_j` equality |
| Smith `sec03.tex` | line 188: `log Z^(k)(U)` defined with `Delta^(k)(U)` | `(B3)(c)` is step-indexed |
| Smith `sec03.tex` | lines 1323-1324: coefficient invariant under rescaling because action density of constant curvature is dimensionless in four dimensions | rescaling invariance of `c`, not step equality of the operator |
| Smith `sec03.tex` | line 1339: `b_j=c[log Z^(j)]` in the units of step `j+1` | defines `b_j`; no `b_j=b` printed |
| Smith `sec03.tex` | proof after line 1410: "its own block lattice" and telescoping `c[Phi_n]=sum_{j<n} b_j=B_n` | telescoping identity; requires identifying the step operators |
| Smith `prop:twoloop` block | `b_k` "does not depend on the depth or the torus"; no "does not depend on the step" | no cross-step equality theorem |
| Smith TeX regex scan | no printed `b_j = b` / `b_j \equiv b` assertion | `PASS tex_no_printed_b_j_equals_constant_b` |
| Lean `TwoLoop.lean` | `def PiZ (T : TorusData I) (k : Nat)`, `def bcoef ... (k : Nat)`; no `bcoef = bcoef` equation | step-indexed, no cross-step equality |
| Lean `SecondMomentScale.lean` | `theorem bj_eq ... (j : Nat)` per step; `theorem rescale` with explicit side condition `(Blk.card : Real) * s^2 = 1` | per-step only; rescale condition explicit |
| Lean `Continuity.lean` | `TorusData.PT : Nat -> (k : Nat) -> ...`; no cross-`k` equality field | step-indexed |
| Balaban UV3 OCR | eq. (61) `log Z^(k)` difference; eq. (63) trace of `C* A_k C`; no `A_k = A_0` | operator explicit but step-indexed |

Verdict: `b_j = b` is not line-locked in the audited TeX/Lean snapshot nor in the printed UV3 Gaussian integral. The exact missing datum is homogeneity: `Delta^(k)` (equivalently the Gaussian-factor kernel at trivial background) must be identified as the same rooted functional on the unit block lattice at every step. Under that premise the prior conditional closure gives `b_j = b = A_L` and the all-window positivity bound (`PROVED-CONDITIONAL`); without it, our model-class hierarchy shows genuine step dependence. Human page-image verification of Balaban's `Delta^(k)` definition remains `OPEN`.

## 7. Corruption controls and reproduction

The certificate runs `60 PASS / 0 FAIL` and includes fail-closed controls:

- exact invariance assertion `b_0 = b_1` is rejected (`PASS corruption_false_invariance_claim_rejected`);
- negated restricted Hessian fails exact LDL and has zero positive Sturm roots;
- full periodic Hessian has exact determinant zero and fails LDL positivity (constant mode);
- block-sum instead of block-average normalization gives a different sequence that is still not step-invariant;
- rescaling `b_1` by `2^(-2m)` for `m=1,2,3` never equals `b_0`;
- tampering with the Smith TeX to insert `b_j \equiv b_0` is detected by the equality regex;
- deleting line 1339 is detected by the line locator;
- replacing `(63)` in UV3 is detected by the OCR locator;
- ordered 60-digit enclosures have width `< 1e-50` for every `b_j`.

Reproduction (pure Python 3 standard library, deterministic): `python3 certify_step_invariance.py > certify.log`. The log records 60 PASS, 0 FAIL, all exact fractions, `sec03.tex` SHA-256, and all locator/control checks.

## 8. Final labels and limits

- `PROVED`: exact rational values and rows for `b_0, b_1, b_2`; exact gaps/ratios; exact LDL/Sylvester and Sturm spectral certificates; exact Montante inverse verification; source SHA/line locators; exact model-class counterexample and corruption controls.
- `COUNTEREXAMPLE` (model class only): one fixed 1D quartic Hamiltonian with iterated block averaging has `b_0 != b_1 != b_2`. Not an actual 4D SU(2) Wilson counterexample.
- `PROVED-CONDITIONAL`: `b_j = b = A_L` and prior all-window lower bound, conditional on unit-lattice homogeneity of `Delta^(k)` across steps.
- `OPEN`: human page-image verification of Balaban's `Delta^(k)`; actual 4D SU(2) Wilson existence, mass gap, `(I1)`, `(I2)`, `E`, OPE/stress-tensor/Wightman reconstruction inputs, and Clay remain open. No actual-Wilson or Clay conclusion is claimed.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
