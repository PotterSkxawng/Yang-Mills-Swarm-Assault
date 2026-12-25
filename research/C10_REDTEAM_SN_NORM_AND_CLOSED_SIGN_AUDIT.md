# Red-team audit of SU(2) weighted spin-network norms and closed-support spin-network sign claims

## Integrator card

- **Exact claims and labels.**
  1. **Erratum E1 (`PROVED`, exact arithmetic).** The earlier finite-group boundary-threshold report stated a full SU(2) weight-profile sum `sum_{j>=1} (2j+1)^(-2) = pi^2/8 - 1 = 0.23370055...` for irreps `j = 0, 1/2, 1, ...`, `d_j = 2j+1`. That sum runs only over odd dimensions `d >= 3` (integer spins `j = 1, 2, ...`), omitting all half-integer spins (even dimensions `d = 2, 4, ...`). The full nontrivial SU(2) weight sum is `sum_{d>=2} d^(-2) = pi^2/6 - 1 = 0.6449340668...`; the omitted even-spin tail is `pi^2/24 = 0.4112335167...`. The correct normalized full profile is `w_d = (pi^2/6 - 1)^(-1/2)/d` (matching the prior weighted Plancherel report), with `sum w_d^2 = 1` and `C_w = 1`. If one intentionally restricts to integer spins only, `pi^2/8 - 1` normalizes that restricted profile (`w = 0` on half-integer spins), not a full profile `w_j proportional to 1/d_j` on all nontrivial irreps. The finite-group Q8/S3/Z3/Z4/D4 constants, the one-hot boundary counterexample, and the actual-Wilson OPEN status are unaffected.
  2. **Erratum E2 (`PROVED`, source-file check).** The preceding campaign dossier still marks the finite-group boundary/log counterexample as `PROVED-CONDITIONAL` pending a check-suite repair and cites a failed assertion log. That log is empty (0 bytes), the check suite reruns `PASS=107 FAIL=0`, and the checked-in log is identical, so the conditional flag is stale. The same dossier still calls the area-32 closed negative support provisional/unverified; the independent evaluation here confirms it, and the dossier's live verdict card needs the corresponding status update.
  3. **Survival S1 (`PROVED` / confirmed finite model class).** Independent exact re-derivation confirms Q8 `C_unw = 7/4` (not `sqrt(4) = 2`), normalized uniform `C = 7/8`, uniform threshold `c* = 4/7`, mean-zero sharp constant `3/2` attained by `phi = (-1,1,-1,0,1)`, and the tightened rational certificate `a = 1, theta* = 1/4, eps = 1/11` (`27/100 > 5/27`). The SU(2) `phi = sign(cos theta)` even-dimensional coefficient formula, its unweighted `l1` divergence, and both contradiction inequalities (`K = 7`; `a = 5/2`, first two even modes) survive. The one-hot Q8 boundary certificate arithmetic also survives. No circularity or quantifier gap was found in these model-class statements.
  4. **Independent confirmation S2 (`PROVED` finite exact / `COUNTEREXAMPLE` in finite lattice-support class).** A fresh pure-stdlib SU(2) evaluator written from scratch for this audit (quaternion `S^3` moments at the 4-valent link plus 2x2 constraint-chain contraction at the 62 degree-2 links; no imports of prior evaluators) independently evaluates both area-32 closed lattice supports at exact amplitude `-1/2147483648 = -2^(-31)`. Their topology is confirmed (`V=32, E=63, F=32, chi=1`, mod-2 boundary `0`, connected, link-degree histogram `{2:62, 4:1}`, nonorientable on degree-2 links). The oriented edge-manifold formula `Amp = +2^{(sum_v c_v) - E}` is independently confirmed on the cube, the `2x2` plane plus boundary loop, the `2x2x2` block boundary, and two cubes touching at a vertex. Scope qualified: the counterexample is nonmanifold (one degree-4 pinch link); closed manifold/edge-manifold positivity remains `OPEN` (orientable part proved; a closed nonorientable edge-manifold candidate is not exhibited here). The numerical equality `Amp = -2^{V-E}` on the two negative supports is a Weingarten accident, not a general nonmanifold sign law.
  5. **Scope/quantifier verdict (`OPEN` for actual Wilson).** Actual 4D SU(2) Wilson `(CF)_SN` (weighted or unweighted), `(UCA*)`, `(CB0)/(CB1)`, seed `E`, and the mass gap remain `OPEN`. No model-class or finite-lattice result is promoted to an actual-Wilson theorem. The lattice corollary for `W_square = phi(tr U_square)` refutes only a universal unweighted coefficient-`l1` estimate from boundedness; it does not contradict weighted Plancherel contraction or any actual-Wilson weighted target.
- **Scope:** finite-group class-function models (Q8 and finite subgroups), SU(2) one-site model class, exact rational arithmetic on finite closed square-plaquette supports in `Z^4`, and source/dossier reconciliation. No actual 4D SU(2) Wilson estimate or continuum statement.
- **Constants:** full SU(2) profile sum `pi^2/6 - 1 = 0.644934066848...`; wrong restricted odd-dimension sum `pi^2/8 - 1 = 0.233700550136...`; omitted even-dimension tail `pi^2/24 = 0.411233516712...`; Q8 `C_unw = 7/4`, `C_norm = 7/8`, `c* = 4/7`, mean-zero `3/2`; `a = 1, theta* = 1/4, eps = 1/11`, `27/100 > 5/27`; `R_7 = 268192/45045`; closed negative amplitude `-2^(-31) = -1/2147483648`; orientable formula `+2^{(sum c_v)-E}`; census `176` canonical pair-XOR supports, `174` evaluated, `2` skipped, exactly `2` negative; `V=32, E=63, F=32, chi=1`, link-degree profile `{2:62, 4:1}`.
- **Files:** `CLAIM.md`, `REPORT.md`, `checks.py`, `checks.log` (`SUMMARY: PASS=47 FAIL=0`, exit 0, pure Python 3 standard library, deterministic; run `python3 checks.py` from the workspace root).
- **One-line public summary:** An independent exact audit corrects the SU(2) weight-profile normalization (`pi^2/6 - 1`, not `pi^2/8 - 1`, for all nontrivial irreps), confirms the Q8/SU(2) norm counterexample and closed-support negative area-32 amplitudes with a fresh evaluator, and flags stale dossier statuses while leaving actual-Wilson targets open.
- **Opening exploited:** the prior-wave finite-group and SU(2) weighted character-norm claims (weighted Plancherel theorem, `phi = sign(cos theta)` obstruction, Q8 sharp constants, boundary/log criterion, and the claimed SU(2) `l2` profile), together with the area-32 closed negative lattice-support census and the orientable edge-manifold positivity theorem. The audit targets quantifiers, constants, normalization/indexing, independence of evaluation, and inherited source fidelity.
- **Ledger item moved:** C10-L4 (independent fresh-evaluator confirmation of the two area-32 negative closed supports in the finite nonmanifold lattice-support class; orientable edge-manifold formula confirmed; closed manifold positivity remains `OPEN`) and C10-L1/C10-L5 (erratum E1 on the SU(2) `l2` profile normalization; survival of finite-group/SU(2) norm and counterexample claims; source-fidelity erratum E2). Actual-Wilson C10-L1 remains `OPEN`.

---

## 1. Erratum E1: SU(2) weighted-profile sum and indexing

For SU(2) irreps labelled by spins `j = 0, 1/2, 1, 3/2, ...` with dimensions `d_j = 2j + 1 in {1, 2, 3, 4, ...}`, the nontrivial dimensions are all integers `d >= 2`, so

```
sum_{j in {1/2,1,3/2,...}} d_j^(-2) = sum_{d>=2} d^(-2) = pi^2/6 - 1 = 0.644934066848...
```

The expression used in the earlier boundary-threshold report,

```
sum_{j>=1} (2j+1)^(-2) = 1/3^2 + 1/5^2 + 1/7^2 + ... = pi^2/8 - 1 = 0.233700550136...,
```

sums only over odd dimensions `d >= 3`, i.e. integer spins `j >= 1`. It omits all even dimensions `d = 2, 4, 6, ...` (half-integer spins `j = 1/2, 3/2, ...`), whose total is

```
sum_{d even, d>=2} d^(-2) = pi^2/24 = 0.411233516712... .
```

Consequences:

1. The full SU(2) profile `w_d = d^(-1) / sqrt(sum_{k>=2} k^(-2))` must use the normalization `sqrt(pi^2/6 - 1)`, exactly as in the prior weighted Plancherel report, not `sqrt(pi^2/8 - 1)`. With the correct normalization, `sum_{d>=2} w_d^2 = 1` and `C_w = 1` in `sum_{d>=2} w_d |a_d(f)| <= C_w ||f||_2 <= C_w ||f||_infinity`.
2. If one deliberately studies the restricted profile supported only on integer spins `j >= 1`, setting `w = 0` on half-integer spins, then `pi^2/8 - 1` is the correct normalization of that restricted profile and the same contraction inequality holds with `C_w = 1`. That restricted statement is not a profile with `w_j proportional to 1/d_j` on all nontrivial SU(2) irreps.
3. Nothing in the Q8/S3/Z3/Z4/D4 finite-group table, the Q8 one-hot boundary/log counterexample, or the actual-Wilson `OPEN` status depends on this normalization. Only the claimed SU(2) `l2` profile constant in the earlier report and its check script needs correction.

Exact rational checks A1-A8 certify: rational brackets for `pi` and `e`; `sum_{d>=2} d^(-2)` inside the `pi^2/6 - 1` bracket; `sum_{d odd>=3} d^(-2)` inside the `pi^2/8 - 1` bracket; the omitted tail `pi^2/24 > 2/5`; and the gap between the two constants.

---

## 2. Survival audit of the C10-L1 model-class claims

### 2.1 Q8 sharp constants and certificates

Using the exact Q8 character table on class sizes `(1,1,2,2,2)`, the audit checks:

- all 25 character orthogonality relations exactly;
- enumeration of all `2^5 = 32` class sign vertices gives unweighted maximum `7/4` (strictly below the Hilbert-Schmidt upper bound `sqrt(4) = 2`);
- with normalized uniform weights `1/2`, the exact maximum is `7/8` (strictly below `1`); at the uniform threshold `c* = 4/7` it equals `1`;
- the mean-zero polytope has 18 vertices and sharp maximum `3/2`, attained by `phi = (-1,1,-1,0,1)`, whose nontrivial character-coefficient absolute sum is `3/2` and whose mean is `0`;
- the tightened certificate `a = 1`, `theta* = 1/4`, `eps = 1/11` satisfies `e/11 < 1/4`, `log(6/5) > 9/50`, `27/100 > 5/27`, and `1/(2e) < 5/27`;
- the one-hot boundary certificate with `eta = 919/10000` satisfies `e eta < 1/4` and `2(eta + eta^3/3) > 1/(2e)`, so the same-budget contradiction is exact.

No error was found in these finite-group claims. Labels: `PROVED` finite exact; Q8 counterexample `COUNTEREXAMPLE` in the finite-group class-function model class.

### 2.2 SU(2) class-function counterexample

For `phi(theta) = sign(cos theta)` on `SU(2)` with `theta` defined by `tr g = 2 cos theta`:

- for even `d = 2k`, product-to-sum gives `I_{2k} = integral_0^{pi/2} sin(2k theta) sin theta dtheta = (-1)^(k-1) (2k)/(4k^2-1)`, hence `a_{2k} = (4/pi) I_{2k} = (8/pi)(-1)^(k-1) k/(4k^2-1)`; the audit verifies this exact rational identity for `k = 1..20`;
- for odd `d >= 3`, both sine terms vanish; for `d = 1`, the mean is zero by the symmetry `theta -> pi - theta`;
- `|a_{2k}| >= (2/pi)/k`, so the unweighted character `l1` norm diverges;
- `R_7 = sum_{k=1}^7 8k/(4k^2-1) = 268192/45045`, and with certified rational bounds on `pi`, `e`, and `log(21/19)`, `L S_7 > 1/(2e)`, while the two-parity budget forces `L S_7 <= 1/(2e)`;
- at the fixed feasible point `a = 5/2`, the first two even modes give `L S_2 > 5/48` while `(5/4) e^(-5/2) < 5/48` via `e^5 > 144`.

The `(UCA*)`-versus-unweighted-`(CF)_SN` counterexample and the weighted Plancherel contraction repair survive independent exact re-derivation in the SU(2) one-site model class. The lattice corollary for `W_square = phi(tr U_square)` is a statement about divergence of the unweighted coefficient `l1` norm of a bounded gauge-invariant function; it is not an actual-Wilson `(CF)_SN` counterexample and does not affect the weighted formulation.

---

## 3. Fresh independent exact SU(2) evaluator and the closed-support negative supports

### 3.1 Method (independent of prior evaluators)

For a product of unit-square face traces with fundamental (`j = 1/2`) labels on every edge, the evaluator written for this audit uses:

1. **Corner variables and 2x2 constraint chains.** Each face loop contributes a cyclic product of link matrix entries, with one row/column corner variable per adjacent edge pair. Integrating a link of degree 2 gives exactly `(1/2) delta delta` for opposite orientation and `(1/2) epsilon epsilon` for equal orientation; the resulting constraints are two 2x2 matrices per degree-2 link (identity or `J = [[0,1],[-1,0]]`). Degree-2 constraint graph components are closed cycles (matrix trace) or paths between boundary corner variables (2x2 transfer matrix).
2. **Quaternion `S^3` moments at the degree-4 link.** The unique degree-4 link contributes four matrix entries, each linear in the four quaternion coordinates `x0..x3` of `U = x0 I + i x1 sigma_1 + i x2 sigma_2 + i x3 sigma_3`. Multiplying four linear forms and integrating over `S^3` uses the exact fourth-moment identity `E[x_a x_b x_c x_d] = (delta_ab delta_cd + delta_ac delta_bd + delta_ad delta_bc)/24`. A 256-assignment sum over the eight boundary corner indices then contracts with the degree-2 path matrices and closed-cycle traces.
3. **Exact arithmetic and no prior-evaluator imports.** All coefficients are Gaussian integers or exact `Fraction`s. The script imports no prior spin-network evaluator and computes from first principles.

### 3.2 Validation on known shapes and orientable edge-manifold theorem

The fresh evaluator reproduces exact values for four independent shapes: unit cube boundary `1/16`; `2x2` flat square plus its `2x2` boundary loop `1/8`; `2x2x2` block boundary `1/4194304`; two unit cubes touching at exactly one vertex `1/256`. It also evaluates the two-cubes-sharing-an-edge shape (one degree-4 link) exactly as `1/256`.

For the orientable edge-manifold theorem, the script independently computes `V`, `E`, `F`, `chi`, link degrees, boundary edges, orientability, and `sum_v c_v` (components of the vertex-link graphs). On all four test shapes it verifies

```
Amp = +2^{(sum_v c_v) - E}
```

exactly (cube: `V=8, E=12, sum_c=8, Amp=1/16`; plane+boundary: `V=9, E=12, sum_c=9, Amp=1/8`; block: `V=26, E=48, sum_c=26, Amp=1/4194304`; vertex-touch: `V=15, E=24, sum_c=16, Amp=1/256`). This confirms the proof's formula on the declared class.

### 3.3 Area-32 negative closed supports

Reading the read-only 176-entry pair-XOR census JSON, the script confirms `176` canonical closed supports, `174` evaluated, `2` skipped for branching complexity, and exactly `2` negative entries. Decoding each negative support independently from its plaquette ids and evaluating with the fresh evaluator gives, for both supports:

```
Amp = -1/2147483648 = -2^(-31);
V = 32, E = 63, F = 32, chi = 1;
mod-2 boundary edges = 0; face graph connected;
link-degree histogram {2: 62, 4: 1}; nonorientable on degree-2 links.
```

Both fresh values agree with the stored census and with `-2^{V-E}`. The negative supports are nonmanifold because of the single 4-valent link, so this is a counterexample to global closed-support positivity in the finite square-plaquette lattice-support class including nonmanifold supports, not a closed manifold counterexample. The orientable edge-manifold positive class is proved; the existence of a closed nonorientable edge-manifold square-plaquette 2-cycle in `Z^4` (and hence closed manifold positivity beyond the orientable theorem) remains `OPEN` in the material audited here. The two skipped area-36 supports are unused; no claim is made about them.

---

## 4. Source-fidelity and scope reconciliation

| Item | Finding | Label |
|---|---|---|
| SU(2) `l2` profile sum | Earlier report used `pi^2/8 - 1`; full SU(2) nontrivial sum is `pi^2/6 - 1`; `pi^2/8 - 1` is only odd dimensions `d >= 3` (restricted integer-spin profile) | `PROVED` erratum E1 |
| Boundary-counterexample dossier status | Dossier says `PROVED-CONDITIONAL` pending check repair and cites failed assertion log; actual log is empty and rerun is `PASS=107 FAIL=0`, identical | `PROVED` erratum E2 (stale source text) |
| Closed-support dossier status | Dossier still says provisional/unverified and `OPEN`; independent exact evaluation confirms both area-32 negative supports | `COUNTEREXAMPLE` finite nonmanifold lattice class |
| Q8 constants, tightened cert, one-hot boundary cert | Independent exact checks confirm all | `PROVED` finite model class |
| SU(2) `phi` divergence and contradiction chains | Independent exact checks confirm both `K=7` and `a=5/2` routes | `PROVED` / `COUNTEREXAMPLE` SU(2) model class |
| Closed-support positivity wording | Must carry the nonmanifold finite-lattice qualifier; closed manifold/edge-manifold nonorientable frontier remains `OPEN`; `-2^{V-E}` on the two negative supports is not a general sign law | scope correction |
| Actual-Wilson targets | `(CF)_SN`, `(UCA*)`, `(CB0)/(CB1)`, seed `E`, mass gap remain `OPEN`; no model-to-Wilson leak | `OPEN` |

---

## 5. Ledger changes and consumer notes

- **C10-L4:** independent fresh-evaluator confirmation of both area-32 negative closed supports (amplitude `-2^{-31}`, nonmanifold, closed, connected) supports moving the finite lattice-support closed-sign leaf from provisional/unverified to `COUNTEREXAMPLE` in the nonmanifold square-plaquette class; orientable edge-manifold positivity `+2^{(sum_v c_v)-E}` is independently confirmed; closed manifold/edge-manifold nonorientable existence remains `OPEN`. Recommended ledger wording must retain the nonmanifold qualifier and must not promote this to a 4D Wilson theorem.
- **C10-L1 / C10-L5:** finite-group Q8 constants, tightened rational certificate, one-hot boundary certificate, weighted Plancherel contraction, and the SU(2) `phi = sign(cos theta)` unweighted-divergence counterexample all survive exact audit. Erratum E1 corrects the previously reported SU(2) `l2` profile normalization from `pi^2/8 - 1` to `pi^2/6 - 1` for all nontrivial irreps. Actual-Wilson weighted `(CF)_SN` remains `OPEN`.
- **C10-L7 / source fidelity:** update the stale dossier statuses (boundary-counterexample conditional flag; closed negative support verified status).
- **Consumer caution:** the finite-group and one-site SU(2) counterexamples obstruct only unweighted/unsigned positive-gas style arguments; weighted `l2`/Hilbert-Schmidt `(CF)_SN` is untouched by them, and negative closed supports do not by themselves break absolute-value weighted norms.

---

## 6. Checks and reproduction

Run from the workspace root:

```
python3 checks.py > checks.log
```

The deterministic pure-stdlib script prints `SUMMARY: PASS=47 FAIL=0` (exit 0): sections A (erratum E1, checks A1-A8), B (finite-group/SU(2) survival, B1-B14), C (fresh independent SU(2) evaluator, test shapes, negative supports, orientable formula, C1-C11), and D (source-fidelity/scope reconciliation, D1-D8). The script reads only the read-only 176-entry census JSON and prior-wave report/log files for reconciliation; its SU(2) evaluations use no prior evaluator code.

**Final labels.** Erratum E1 (`pi^2/6 - 1` full SU(2) profile) and E2 (stale dossier status): `PROVED` exact/source-file facts. Q8 constants/certificates, weighted Plancherel, SU(2) `phi` coefficient/divergence, and independent area-32 amplitude/topology: `PROVED` finite exact. Area-32 negative closed nonmanifold supports: `COUNTEREXAMPLE` in the finite lattice-support class. Closed manifold/edge-manifold nonorientable frontier, actual 4D SU(2) Wilson `(CF)_SN`, `(UCA*)`, `(CB0)/(CB1)`, seed `E`, and mass gap: `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
