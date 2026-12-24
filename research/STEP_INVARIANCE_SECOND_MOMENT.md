# Step invariance of the Balaban-Smith second-moment constants: exact 4D certificates, line-level frontier, and a model-class separator

## Integrator card

- **Exact claims and labels:** (1) `PROVED` (exact finite 4D model): an explicit rational gauge-invariant PSD bond covariance on the open 4D unit box `{0,1}^4` has Smith second-moment coefficient `beta[A2,A2] = 1` exactly, with `pi D = 0`, `A2 - A1 = D(x1 x2)`, and all tested affine rescaling identities exact; its Gram matrix and a companion Gaussian determinant operator are certified positive definite by exact LDL pivots and an exact Gershgorin lower bound. (2) `PROVED` (exact arithmetic): the companion determinant model has nonzero rational second derivative `-189854968/590101875`. (3) `PROVED` (exact arithmetic): under a block of `L^(d m)` fine roots seeing curvature `s = L^(-2 m)`, the coefficient multiplier is `L^((d-4)m)`; it is identically 1 in dimension 4 and equals `2^(-m)` in dimension 3 (for `L=2`). (4) `PROVED` (text locators): the Smith TeX and Lean snapshots state `b_j = c[log Z^(j)]` per step and bound `b_k` across depth/torus, but contain no `b_j = b` step-equality theorem; the Lean definitions `PiZ T k` and `bcoef T k` are step-indexed and `TorusData.PT` has no cross-step equality law. (5) `COUNTEREXAMPLE` (model class only): step-dependent kernels with `b_j = 1 +- 1/10` satisfy the cumulative one-loop bound with `E = 1/10`, are gauge-invariant PSD at every step, and have alternating second-moment coefficient, so the printed/formal kernel hypotheses alone do not force step invariance. (6) `PROVED-CONDITIONAL`: Balaban's step invariance `b_j = b = A_L` and the prior conditional positivity closure follow once one adds the explicit unit-lattice homogeneity premise that `Delta^(k)` is the same rooted functional at every step.
- **Scope:** Finite 4D lattice model, exact rational linear algebra, exact rescaling arithmetic, and Smith TeX/Lean text locators. This is not a computation of Balaban's actual infinite-volume operator, not a proof about actual 4D SU(2) Wilson, and not a Clay or mass-gap claim.
- **Constants:** Open box has 16 sites, 32 internal bonds, gradient rank 15, transverse dimension 17; `m^2 = 1/4`; Gershgorin `lambda_min >= 1/4`; `beta = 1`; `beta_det = -189854968/590101875`; rescaling factors: dimension 4 gives 1, dimension 3 gives `1/2` at `m=1` and `1/4` at `m=2`; alternating step model `A_L = 1`, `delta = E = 1/10`.
- **Files:** `REPORT.md`, `certify_step_invariance.py`, `certify.log` (44 PASS / 0 FAIL, pure Python 3 standard library, deterministic).
- **One-line public summary:** Exact 4D finite-model and source-line certification shows the second-moment rescaling identity is exactly dimension-4 critical, while step invariance of the Balaban-Smith constants is not printed or formalized and needs an explicit unit-lattice homogeneity premise.
- **Opening exploited:** The prior conditional step-invariance argument identifying `b_j = c[log Z^(j)]` across steps, together with the Smith `sec03.tex`/Lean snapshot around clauses `(B3)(c)`, Lemma `lem:secondmoment`, Proposition `prop:twoloop`, and the Lean `bj_eq`, `bcoef`, `PiZ`, `rescale`, and `TorusData` definitions.
- **Ledger item moved:** Step invariance of Balaban `(B3)(c)`/Smith second-moment constants. The status is sharpened from a vaguely line-locked conditional to an explicit premise frontier: the finite 4D rescaling algebra is certified exactly, a model-class counterexample shows the stated kernel/DS2 bounds do not imply constancy across steps, and line locators show the Smith TeX/Lean snapshot never states or proves `b_j = b` across `j`.

## 1. What is being tested

Smith's Lemma `lem:secondmoment` (section 3, line 1339 of the audited snapshot) states

`b_j = c[log Z^(j)]` in the units of step `j+1`,

where `c[Psi] = beta[Psi] = sum_x Pi^Psi_12(x) x_1 x_2` for a translation-invariant gauge-invariant functional `Psi` with an exponentially local rooted decomposition. The Gaussian factor `log Z^(k)(U)` in `(B3)(c)` (line 188) is defined via `Delta^(k)(U)`. Proposition `prop:twoloop` proves that the limit `b_k` equals the coefficient of `log Z^(k)` alone and "does not depend on the depth or the torus"; it does not say that `b_k` is independent of the step index `k`. The lean formalization is explicit about this: `def PiZ (T : TorusData I) (k : Nat)`, `def bcoef (T : TorusData I) (k : Nat)`, and `theorem bj_eq ... (j : Nat)` are all step-indexed. `TorusData.PT` has type `Nat -> (k : Nat) -> ...` with continuity and nearness fields, but no field equating different `k`.

The prior conditional closure needs `b_j = b` for all `j`; then the cumulative bound `|B_n - c_G n log L| <= E` with `B_n = sum_(j<n) b_j = n b` forces `b = c_G log L = A_L`. The missing premise is therefore exactly the step-independence of the rooted functional `c[log Z^(j)]`, not the cumulative estimate.

## 2. Exact finite 4D second-moment certificate

The model is the open 4D unit box `{0,1}^4`: 16 sites, 32 internal bonds, and forward difference matrix `D` of shape 32 by 16 with `(D phi)_(x,mu) = phi(x+e_mu) - phi(x)`. Exact rational nullspace computation gives `dim ker D = 1` and `dim ker D^T = 17`, so `rank D = 15`.

Define `A2_b = x_1` on the four bonds in direction `mu=1` (the `e_2` direction), and `A1_b = -x_2` on the four bonds in direction `mu=0` (the `e_1` direction), both zero elsewhere. The exact identity `A2 - A1 = D(x_1 x_2)` is verified (the discrete constant-curvature pair of the Smith proof).

Let `Z` be a 32 by 17 rational basis of `ker D^T`, `G = Z^T Z`, and `pi = Z G^(-1) Z^T`. Exact checks:

- `G` is symmetric positive definite by exact LDL pivots (all 17 pivots positive), so `pi` is a PSD Gram covariance.
- `pi^2 = pi` and `pi` is symmetric; `pi D = 0` exactly, so `pi` is gauge invariant.
- `beta = <A2, pi A2> = 1` exactly, positive; `<A2, pi A2> = <A2, pi A1> = 1`.
- For `psi` in `{x_0 x_1 x_2, x_0 x_1 + x_3, x_0 x_1 x_2 x_3}` and `s` in `{1/2, 2/3, -1/3}`, the exact affine identities `<s A2 + D psi, pi(s A2 + D psi)> = s^2 beta` and `<A2, pi(A2 + D psi)> = beta` hold in all tested cases.

This is a finite 4D instance of the algebraic core of `lem:secondmoment` and its rooted gauge-invariance reduction; it is not Balaban's operator.

A companion Gaussian determinant model uses the same graph with covariant difference `(D_a phi)_e = phi(head) - phi(tail) + a_e phi(tail)`, operator `L(a) = D_a^T D_a + (1/4) I`, and background `a = F A2`. Exact rational computation gives:

- `L_0` is symmetric positive definite by exact LDL pivots;
- exact Gershgorin: every eigenvalue of `L_0` satisfies `lambda >= 1/4`, because `diag_i - sum_(j != i) |L_0(i,j)| = 1/4` on every site;
- `[F^2] (-1/2 log det L(F)) = -189854968/590101875`, approximately `-0.32173252796392148390`.

Thus the second-moment coefficient is computable exactly from a PSD operator on a 4D box and is nonzero for a gauge-covariant determinant, while its value in this model is not asserted to equal Balaban's.

## 3. Exact dimension-4 rescaling identity

For a block of `L^(d m)` fine roots in dimension `d`, the pulled-back constant-curvature potential scales as `s = L^(-2 m)` (the block resolution shrinks curvature by `L^(2 m)`). Since each root contributes `s^2 beta`, the block multiplier is

`card * s^2 = L^(d m) * L^(-4 m) = L^((d-4) m)`.

Exact rational rows for `L = 2`:

| d | m | card | s | card * s^2 |
|---|---|---|---|---|
| 4 | 1 | 16 | 1/4 | 1 |
| 4 | 2 | 256 | 1/16 | 1 |
| 3 | 1 | 8 | 1/4 | 1/2 |
| 3 | 2 | 64 | 1/16 | 1/4 |
| 2 | 1 | 4 | 1/4 | 1/4 |

At `d = 4` the multiplier is exactly 1 for `m = 1,2,3,4`; at `d = 3` it is `2^(-m) != 1` for every tested `m`. This is the exact arithmetic behind the Lean `rescale` theorem (`card * s^2 = 1` for the block) and `Bn_eq`. It certifies why unit-lattice rescaling of the second-moment coefficient is exactly scale-free in four dimensions but not in other dimensions. It supports the conditional step-invariance argument once the canonical unit-lattice identification is adopted; it does not by itself prove that Balaban's `Delta^(k)` is the same operator at every step.

## 4. Line-level source verdict

The audited Smith snapshot `sec03.tex` has SHA-256 `513bc045c79119860537e0510b38d0267fb1f45a98c001970b0c36ad8fbb5142`. Verified locators:

- line 126: the structural theorem says none of the constants depends on the step, depth, torus, or coupling; this is a statement about constants of the structural theorem, not about equality of `b_j` across `j`;
- line 188: clause `(B3)(c)` defines `log Z^(k)(U)` with `Delta^(k)(U)`;
- line 1339: `b_j = c[log Z^(j)]` in the units of step `j+1`;
- the `prop:twoloop` block says `b_k` "does not depend on the depth or the torus" but does not state step-independence; a scan of the TeX finds no printed assertion of the form `b_j = b` (constant across `j`);
- Lean `TwoLoop.lean`: `PiZ` and `bcoef` take the step index `k`, and no theorem equates `bcoef` at two steps;
- Lean `SecondMomentScale.lean`: `bj_eq` is proved separately for each `(j : Nat)`; `rescale` carries the explicit side condition `(Blk.card : Real) * s^2 = 1`;
- Lean `Continuity.lean`: `TorusData.PT : Nat -> (k : Nat) -> ...` is indexed by step, with continuity and `near` bounds but no cross-step equality field.

**Verdict:** `b_j = b` (and hence `b_j = A_L`) is not a line-locked theorem of the audited TeX/Lean snapshot. It is a structural identification requiring the extra premise that `Delta^(k)` (equivalently the Gaussian-factor kernel at trivial background) is the same rooted functional on the unit block lattice for every `k`. Under that premise the prior conditional positivity and Remark 4.7 last-window closure are valid (`PROVED-CONDITIONAL`); without it the cumulative bound alone does not decide step dependence. Human page-image verification of Balaban's definition of `Delta^(k)` remains open.

## 5. Model-class counterexample to forcing step invariance

Take `A_L = 1`, `delta = E = 1/10`, and `b_j = 1 + (-1)^j / 10`, so `b_0 = 11/10`, `b_1 = 9/10`, and so on. The cumulative sums satisfy `B_n = n` for even `n` and `B_n = n + 1/10` for odd `n`, hence

`|B_n - n A_L| <= 1/10 = E` for all `n = 0,...,12` exactly.

For each `j = 0,...,5`, define `pi_j = (b_j / beta) pi = b_j pi`. Exact checks certify that every `pi_j` is symmetric, gauge-invariant (`pi_j D = 0`), PSD (the scaled Gram matrix `G / b_j` has all exact LDL pivots positive; `b_j > 0`), and satisfies `<A2, pi_j A2> = b_j`. Thus all the printed/formal one-step kernel properties (gauge invariance, positivity, finite-support decay, step bounds) and the cumulative bound `DS2` hold while the second-moment constant alternates with the step. This is a counterexample in the model class of abstract kernels/TorusData, not a counterexample inside Balaban's actual construction. It shows that the missing homogeneity premise is genuine and cannot be inferred from the bounds alone.

## 6. Corruption controls and reproduction

The certificate script logs 44 PASS / 0 FAIL and includes negative controls that fail closed:
- adding a rank-one gradient direction to `pi` makes `pi D != 0` and is rejected;
- negating the Gram matrix gives a nonpositive LDL pivot and is rejected;
- injecting a dimension-3 block factor into the dimension-4 identity gives `1/2 != 1` and is rejected;
- tampering with the Smith TeX assertion to insert a false `b_j = b_0` equality is detected by the source scan;
- the alternating `b_j` sequence passes the cumulative `DS2` bound while failing step constancy, so any checker that assumes constancy from `DS2` alone rejects the valid model.

Reproduction (pure standard library, deterministic): `python3 certify_step_invariance.py > certify.log`. The log records every PASS line, the exact fractions, the source SHA-256, and the final `SUMMARY: 44 PASS / 0 FAIL / 44 total`.

## 7. Final labels and limits

- `PROVED`: finite-model exact discriminant/PSD/gauge identities, exact rational `beta = 1` and `beta_det = -189854968/590101875`, exact LDL and Gershgorin positivity certificates, dimension-4 rescaling factor table, source SHA and line locators, and the alternating model-class separation.
- `PROVED-CONDITIONAL`: `b_j = b = A_L` and the resulting all-step positivity/last-window closure, conditional on the explicit unit-lattice homogeneity of `Delta^(k)` across steps.
- `COUNTEREXAMPLE` (model class only): step-dependent PSD gauge-invariant kernels satisfying the cumulative one-loop bound with alternating second-moment constant. This is not an actual 4D SU(2) Wilson counterexample.
- `OPEN`: actual Balaban `Delta^(k)` step equality at human page-image level; actual 4D SU(2) Wilson existence, mass gap, OPE, stress-tensor, clustering, and reconstruction inputs. No actual-Wilson or Clay conclusion is claimed.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
