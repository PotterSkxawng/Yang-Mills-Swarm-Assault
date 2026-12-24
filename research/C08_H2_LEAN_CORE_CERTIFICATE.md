# Integrator card

- **Exact claims / labels:**
  1. `PROVED` (Lean 4 kernel-checked, `import Init` / `Rat` only, no Mathlib, zero `sorry`/`axiom`, standard kernel axioms only): the file `H2Core.lean` has 47 declarations total (helper lemmas plus 14 main audited theorems) in namespace `YM.earlier report`; the 14 main audited declarations are:
     - exact rational arithmetic `1 - (1/2)^4 = 15/16` (withdrawn report rate), `1 - (1/2)^2 = 3/4` (corrected report rate), `(9/16)(1/2)^2 = 9/64`, positivity/ordering;
     - abstract power loss `phase_pow_le : 0 <= m <= 1 -> 2 <= s -> m^(2s) <= m^4` (pure inequality; not a model parity claim);
     - split core `split_CA_bound : V <= Var <= C_A E' -> E' <= E -> C_A > 0 -> V/E <= C_A`, layered instantiation `layered_CA_bound : ... -> (9/16) m^2 (L0/n0) <= C_A`, exact half specialization `layered_CA_bound_half : ... -> (9/64)(L0/n0) <= C_A`;
     - divergence `CA_diverges : n0 > 0 -> forall K, exists j, K < (9/64) 2^j / n0`;
     - gauge-compression block algebra `compression_frontier : FullH2 <-> InvH2 /\ PerpH2` (zero-preserving hypotheses), complement floor `complement_floor`, `complement_floor_CA : C_A^{-1} <= lam -> 1/lam <= C_A` with no `C_B` term, universal single-link bound `lambda_le_one : lam <= 1`;
     - `BP_loc` scalar summation core `bploc_scalar_core`, parametric in the per-cube loss threshold `delta` (`E >= delta * S`), and corrected-rate corollary `bploc_scalar_core_corrected_half` (`delta = 3/4` at `m = 1/2`).
  2. `PROVED` (independent exact-rational certificate, pure Python 3 stdlib, `certify.py` -> `certify.log`, **266 PASS / 0 FAIL**, exit 0): from-scratch re-verification of every bracket in the earlier report 2D Z2 `2x2 -> 1x1` full-space/invariant H2 certificate at `m = 0, 1/2, 4/5`:
     - rebuilt 256 link configurations, 4 plaquettes, 32 gauge orbits of size 8, 8 gauge-character sectors of dimension 32;
     - for every reported bracket `[lo, hi]` of `max x^T A x / x^T B x` (trivial-sector `C_A`, `C_B^inf`, `C_B(C_A=1)`, `C_B(C_A=2)`; complement floor in all 7 nontrivial sectors): upper bound certified by exact rational `LDL^T` positive-definiteness of `hi*B - A`; lower bound certified by an explicit rational witness (`D = 10^12`) with exact Rayleigh quotient in `[lo, hi]`;
     - aggregate identities `floor_lo = max_s lo_s`, `floor_hi = max_s hi_s`, `full_CA = max(gi_CA, floor)` verified in exact `Fraction`; sector split `6 x floor + one outlier` verified; product-Haar floor bracketed `[1, 100001/100000]` at `m = 0`;
     - independent 256-configuration re-enumeration of the two-line layered Z2 toy: density normalisation, local character orthonormality and `max ||P f_A||^2 = m^4 = 1/16` confirmed (toy only, see erratum below).
  3. `COUNTEREXAMPLE` (inherited report erratum, absorbed and audited): the earlier report model claim that only even matched line sets occur (`P_x phi = 0` on odd sets) and the resulting per-cube bound `||P_x phi||^2 <= m^4` are false; exact report witness is `1/10 > 1/16 = m^4` at `m = 1/2` (ratio `8/5`), the sharp per-cube ceiling is `m^2`, and the corrected sign-character rate is `BP_loc(n', 1 - m^2)` (`3/4` at `m = 1/2`). This package does not assert the withdrawn `15/16` model theorem; its `phase_pow_le` is an abstract inequality and its `BP_loc` scalar core is parametric in `delta` with the corrected `3/4` corollary.
  4. `OPEN` (scope ceiling): actual finite-beta 4D SU(2) Wilson `(H2)_diag`, `(H2)`, `(H1)`, `BP_loc`, `(X_avg)`, `(BL)`, UV-wing, continuum, and the Clay mass gap remain `OPEN`; nothing here is an actual-Wilson theorem.
- **Scope:** machine-checked rational/finite-algebraic formalization and an independent exact-rational certificate for Campaign C08 ledger items C08-L7 and C08-L4. No analytic/real-coefficient theorem and no 4D SU(2) Wilson claim.
- **Constants:** `1 - (1/2)^4 = 15/16` (withdrawn rate); `1 - (1/2)^2 = 3/4` (corrected rate); `(9/16)(1/2)^2 = 9/64`; surviving separator `C_A >= (9/16) m^2 L0/n0` = `9L0/(64n0)` at `m = 1/2`; erratum witness `1/10 > 1/16`; earlier report floors at `m = 0`: `[1, 100001/100000]` (outlier hi `50001/100000`), at `m = 1/2`: `[1893730083728/938571609723, 25221/12500]` ~ `2.017672` (sector-5 outlier `[517687686817/345125124559, 150001/100000]` ~ `1.5`), at `m = 4/5`: `[48202447525863379/3705962776082388, 1300673/100000]` ~ `13.006727` (sector-5 outlier `[839811311594591/79982029679523, 1050001/100000]` ~ `10.5`); certificate 266 PASS / 0 FAIL; Lean compile exit 0, axiom audit exit 0, 14 main audited declarations on `[propext, Classical.choice, Quot.sound]`.
- **Files:** `REPORT.md` (this), `H2Core.lean`, `AxiomAudit.lean`, `certify.py`, `certify.log`, `compile_final.log`, `axiom_audit.log`, `lean_scan.py`, `lean_scan.log`, `H2Core.olean`, `CLAIM.md`; all under the working directory.
- **One-line public summary:** A Lean 4 pure-core formalization and an independent 266-check exact-rational certificate pin the algebraic skeleton of the C08 separator and gauge-compression results (surviving `C_A >= 9L0/(64n0)`, compression frontier floor, corrected `3/4` local-loss summation core) while explicitly recording the refuted `m^4` phase bound and keeping actual Wilson statements open.
- **Opening exploited:** earlier report Theorem 2.1 / Lemmas 2.2-2.3 (layered separator split bound and projection summation proof), earlier report Theorem 1 and `z2_2x2_full_results.json` (gauge-compression full-vs-invariant frontier and exact rational brackets), reconciled with the report erratum (`1/10 > 1/16`, corrected ceiling `m^2`, corrected rate `1 - m^2`).
- **Ledger item moved:** **C08-L7** (composite split/capacity constants `C_A` and counterexample separators) and **C08-L4** (gauge compression: full vs invariant H2, universal `lambda_min^perp` bounds). Status change: algebraic core of `C_A >= (9/16)m^2 L0/n0` and its divergence, and the block frontier/floor algebra, are now kernel-checked in Lean 4 with an axiom audit; all earlier report exact finite-space floor/frontier brackets are independently re-certified from scratch (266/266 PASS); the `m^4` model claim is recorded `COUNTEREXAMPLE` and the corrected `3/4` scalar rate is formalized. Actual-Wilson targets remain `OPEN`.

---

# 1. What was formalized, and statement fidelity

The C08 campaign mixes exact finite/rational algebra, finite model-class theorems, and open analytic Wilson targets. This work formalizes the strongest rational/finite/algebraic core and audits fidelity to the source statements.

| Source statement | Lean declaration / certificate | Fidelity and limits |
|---|---|---|
| earlier report constants `1 - (1/2)^4 = 15/16`, `(9/16)(1/2)^2 = 9/64`; report corrected `1 - (1/2)^2 = 3/4` | `varpi_at_half`, `corrected_rate_at_half`, `split_const_at_half`, `varpi_pos`, `varpi_lt_one`, `split_const_pos` | Exact rational equalities/inequalities; `15/16` is arithmetic only (withdrawn as a model rate). |
| earlier report Lemma 2.3 phase bound `m^{2|S|} <= m^4` for even `|S| >= 2` | `phase_pow_le` | The inequality itself is proved; the model premise that only even `|S| >= 2` occur is `COUNTEREXAMPLE` (`1/10 > 1/16`). |
| earlier report `C_A >= Var/E' >= (9/16)m^2 L0/n0` from `Var(f_4) >= m^2` and `E' <= 16 n0/(9 L0)` | `rat_div_le_iff`, `rat_le_div_iff`, `split_CA_bound`, `layered_CA_bound`, `layered_CA_bound_half` | Pure rational algebra; the model inputs (`Var(f_4) >= m^2`, `E'` bound) are not re-proved here (they are earlier report/earlier report model results). |
| Divergence of `9L0/(64n0)` along `L0 = 2^j` | `rat_lt_two_pow`, `CA_diverges` | Exact Archimedean/`2^j` growth proof over `Rat`, no analytic input. |
| earlier report Theorem 1: `S^full <-> S^gi /\ C_A >= 1/lambda_min^perp`; `C_B` unchanged; `lambda_min^perp <= 1` | `FullH2`, `InvH2`, `PerpH2`, `compression_frontier`, `complement_floor`, `complement_floor_CA`, `lambda_le_one` | Abstract quadratic-form algebra on a block-diagonal split `X x Y`; does not formalize the measure-theoretic derivation that `P'_x`, `L'`, `Q` commute with the gauge average. Those are inherited operator identities; the formalized part is the exact splitting/floor algebra. |
| earlier report `BP_loc` summation step: per-mode cube loss `>= n'^4 (1 - m^4)` gives `E >= (1 - m^4) Var` | `bploc_scalar_core` (parametric `delta`), `bploc_scalar_core_corrected_half` (`delta = 1 - m^2 = 3/4` at `m = 1/2`) | Finite-list summation core over `Fin K`, `Fin N` with exact swap/linearity lemmas. The per-mode gap hypothesis is assumed; coverage-count geometry and the model-level phase bound are not proved in Lean. With the report correction the valid instantiation is `delta = 3/4`, not `15/16`. |
| earlier report exact brackets at `m = 0, 1/2, 4/5` | `certify.py` / `certify.log` | Rebuilds the model from scratch; every reported upper bound is a rational `LDL^T` PD certificate and every lower bound an explicit rational witness. `hi` bounds are deliberately conservative (`1e-5` grid); the certificate proves the reported rational brackets, not the decimal floats. |
| earlier report two-line toy `max ||P f_A||^2 = m^4 = 1/16` | `certify.py` A10-A13 | Re-enumerated in 256 configurations. It certifies the toy only; it does not certify the all-lines 4D model bound (refuted by `1/10 > 1/16`). |

# 2. Lean 4 pure-core formalization (`H2Core.lean`)

Environment: Lean `4.37.0-rc2`, `import Init` only (no Mathlib), compiled directly with the provisioned toolchain binary; output log `compile_final.log` shows `COMPILE_EXIT=0` with no warnings or errors. `H2Core.lean` defines its own list-sum machinery (`lsum`, `fsum`, `doubleSum`) over `Rat`.

## 2.1 Rational helpers and constants

- `rat_mul_le_mul`, `rat_div_le_iff`, `rat_le_div_iff`, `rat_div_pos`: order/division helpers.
- `varpi_at_half : 1 - (1/2)^4 = 15/16`, `corrected_rate_at_half : 1 - (1/2)^2 = 3/4`, `split_const_at_half : (9/16)*(1/2)^2 = 9/64`; `varpi_pos`, `varpi_lt_one`, `split_const_pos`.

## 2.2 Power loss

- `rat_pow_le_one : 0 <= m <= 1 -> m^n <= 1`.
- `rat_pow_le_pow_add`, `rat_pow_le_pow_of_le : i <= j -> m^j <= m^i`.
- `phase_pow_le : 0 <= m <= 1 -> 2 <= s -> m^(2s) <= m^4` (via `2s >= 4`). This is an algebraic inequality only; see §4 on the model-level erratum.

## 2.3 Split constraint and layered `C_A` bound

- `split_CA_bound`: from `V <= Var`, `Var <= CA * E'`, `E' <= E`, `0 < E`, `0 < CA`, conclude `V / E <= CA`.
- `layered_CA_bound`: with `Var >= m^2`, `E' <= 16 n0/(9 L0)`, `0 < m,n0,L0,CA`, conclude `(9/16) m^2 (L0/n0) <= CA`.
- `layered_CA_bound_half`: at `m = 1/2`, conclude `(9/64)(L0/n0) <= CA`.
- `CA_diverges`: for every `K : Rat` and `n0 > 0`, there exists `j` with `K < (9/64) * 2^j / n0`. Proof builds `j` from `K.ceil.natAbs + 1` (`rat_lt_natAbs_ceil`), uses `j <= 2^j` (`rat_two_pow_ge`), and scales by `(9/64)/n0 > 0`.

## 2.4 Gauge-compression block algebra

For arbitrary types `X`, `Y` with zeros:

- `FullH2 Lgi Pgi Tgi Lperp normSq a b := forall x y, Lgi x + Lperp y >= a*(Pgi x + normSq y) + b*Tgi x`.
- `InvH2 ... a b := forall x, Lgi x >= a*Pgi x + b*Tgi x`.
- `PerpH2 ... a := forall y, Lperp y >= a*normSq y`.
- `compression_frontier`: assuming the five quadratic forms vanish at `0`, `FullH2 <-> InvH2 /\ PerpH2`. Forward direction evaluates at `(x,0)` and `(0,y)`; converse adds the two inequalities. This is the exact algebraic content of the orthogonal split `L^2 = A' ⊕ A'^⊥` with `P = P_gi ⊕ I`, `T_c = T_gi ⊕ 0`: the `C_B` term lives entirely in the invariant block.
- `complement_floor`: if `normSq yStar > 0`, `lam` is a lower bound (`forall y, lam*normSq y <= Lperp y`) attained at `yStar` (`Lperp yStar <= lam*normSq yStar`), and the complement H2 inequality holds at `a`, then `a <= lam`. `complement_floor_CA` converts `a = 1/CA` to `1/lam <= CA`.
- `lambda_le_one`: if a nonzero mode has `Lperp yStar <= normSq yStar` and `lam` is the complement minimum, then `lam <= 1`. This is the algebraic skeleton of the universal single-link bound `lambda_min^perp <= 1`, hence `C_A >= 1` for full-space H2.

## 2.5 `BP_loc` scalar summation core

Implemented with `lsum : List Rat -> Rat`, `fsum n f = lsum ((List.finRange n).map f)`, `doubleSum`, and proved sum lemmas (`lsum_nonneg`, `lsum_map_le`, `lsum_map_congr`, `lsum_map_add`, `lsum_map_mul_left`, `lsum_swap`, `fsum_swap`, `rat_sq_nonneg`).

`bploc_scalar_core`: for `c : Fin N -> Rat`, `loss : Fin K -> Fin N -> Rat`, `nprime > 0`, `delta <= 1`, if
- for every mode `i`, `nprime^4 * delta <= fsum K (fun x => loss x i)` (the per-mode total loss: at least `n'^4` cubes meet the support, each losing at least `delta`);
- `E = (1/nprime^4) * doubleSum K N (fun x i => c i^2 * loss x i)`;
- `S = fsum N (fun i => c i^2)`;

then `E >= delta * S`. Proof: swap sums, pull `c_i^2` inside, bound each mode term using `c_i^2 >= 0`, pull the constant `delta` out, and divide by `nprime^4 > 0`.

`bploc_scalar_core_corrected_half` instantiates `delta = 3/4` (`1 - (1/2)^2`): `E >= (3/4) * S` under the corrected per-mode loss gap `n'^4 * (3/4)`.

# 3. Independent exact-rational certificate (`certify.py`)

`python3 certify.py` (pure stdlib, deterministic) returns **266 PASS / 0 FAIL**, exit 0 (`certify.log`).

## 3.1 Part A: C08-L7 rational core

- A1-A9: constants, positivity, phase power inequality on sample rationals (`m in {1/2,1/3,4/5,9/10}`, `s = 2..8`), split-ratio identity `m^2/(16 n0/(9 L0)) = (9/16)m^2 L0/n0`, strict monotonicity and divergence of `(9/64) 2^j / n0` for `n0 = 2` (`j = 8 -> 18`, `j = 11 -> 144`).
- A10-A13: two-line layered Z2 toy (`M = 4` links per line, 2 lines, 256 configurations, `m = 1/2`): `Z = 256`, exact local character orthonormality for `k = 1, 2`, every `||P f_A||^2 <= m^4`, and `max ||P f_A||^2 = 1/16 = m^4` exactly.

## 3.2 Part B: earlier report exact 2D Z2 `2x2 -> 1x1` model

The script rebuilds rather than imports the model: `NF = 256` link configurations on 8 links, 4 plaquettes with integer weights `w(U) = prod_p (q + p s_p)`, gauge rank 3 with 8 gauge transformations, 32 orbits of size 8, 8 gauge-character sectors of dimension 32, four cube conditional-expectation tables, the coarse 4-value pushforward table for the trivial sector, and exact rational matrices `L`, `Q`, Gram `G`, and mean-zero restrictions `L0, Q0, G0, P0 = G0 - Q0`.

For a reported bracket `[lo, hi]` of `max_x x^T A x / x^T B x`, the script certifies:
- **upper:** `hi*B - A` is positive definite, proved by exact rational `LDL^T` with all pivots `> 0` (a sufficient condition by Sylvester's criterion; if the factorization succeeds the certificate is checkable by exact multiplication);
- **lower:** an independently computed generalized eigenvector is rounded to denominator `10^12`, and the exact rational Rayleigh quotient `qform(A,x)/qform(B,x)` is checked to lie in `[lo, hi]`.

Exact `Fraction` arithmetic is used throughout; no floating-point value is trusted, floats only propose a witness vector.

### Aggregate complement-floor brackets verified

| `m` | Witnessed floor interval `[lo, hi]` | Approx. | Outlier sector 5 `[lo, hi]` | Sector split |
|---:|---|---:|---|---|
| `0` | `[1, 100001/100000]` | `1` | `[104427206534/208854413073, 50001/100000]` | 6 sectors `lo = 1`, 1 outlier `hi ~ 1/2` |
| `1/2` | `[1893730083728/938571609723, 25221/12500]` | `2.017672` | `[517687686817/345125124559, 150001/100000]` | 6 sectors `lo > 2`, 1 outlier `hi < 1.51` |
| `4/5` | `[48202447525863379/3705962776082388, 1300673/100000]` | `13.006727` | `[839811311594591/79982029679523, 1050001/100000]` | 6 sectors `lo > 13`, 1 outlier `hi < 10.51` |

Additional checks per `m`:
- trivial-sector brackets `gi_CA`, `gi_CBinf`, `gi_CB_CA1 = CB_at_CA1`, `CB_at_CA2` all independently certified (`hi*B - A` PD + rational witness);
- all 7 nontrivial sectors' individual `[Cfloor_lo, Cfloor_hi]` brackets certified, and character labels matched to the reported JSON;
- `perp_Cfloor_lo = max_s lo_s` and `perp_Cfloor_hi = max_s hi_s`;
- `full_CA_lo = max(gi_CA_lo, perp_Cfloor_lo)` and `full_CA_hi = max(gi_CA_hi, perp_Cfloor_hi)` in exact `Fraction`;
- at `m = 0` product-Haar floor bracketed exactly around `1` (`[1, 100001/100000]`), consistent with `lambda_min^perp = 1` and `C_A >= 1`.

Observed aggregate values (reported): `full_CA` at `m=0`: `[1, 100001/100000]`; at `m=1/2`: floor `2.017672` dominates `gi_CA ~ 0.757187`; at `m=4/5`: floor `13.006727` dominates `gi_CA ~ 0.973284`. This independently confirms the exact floor/frontier identities and the large sector non-uniformity of the complement floor on this toy model.

# 4. Axiom, `sorry`, and statement-fidelity audit

## 4.1 Lean kernel audit

- `compile_final.log`: `COMPILE_EXIT=0`; `H2Core.lean` compiled to `H2Core.olean` with Lean `4.37.0-rc2`; no errors/warnings.
- `AxiomAudit.lean` compiled with `LEAN_PATH=.` against the fresh olean; `AUDIT_EXIT=0`; `axiom_audit.log` lists all 14 declarations:
  `varpi_at_half`, `corrected_rate_at_half`, `split_const_at_half`, `phase_pow_le`, `split_CA_bound`, `layered_CA_bound`, `layered_CA_bound_half`, `CA_diverges`, `compression_frontier`, `complement_floor`, `complement_floor_CA`, `lambda_le_one`, `bploc_scalar_core`, `bploc_scalar_core_corrected_half` - every one depends only on `[propext, Classical.choice, Quot.sound]`; no `sorryAx`, no new axioms.
- `lean_scan.py` -> `lean_scan.log`: comment-stripped token scan finds 0 code-level `sorry`, `axiom`, `admit`, `native_decide`, `implemented_by`, `extern`, `unsafe`, `partial`; 47 declarations (helpers plus 14 audited main theorems).

## 4.2 Statement-fidelity caveats (explicit)

1. `phase_pow_le` is a pure rational inequality; it is **not** a formalization of "only even matched sets occur". That model premise is false in the all-lines model (report witness `1/10 > 1/16`).
2. `bploc_scalar_core` is parametric in `delta` and assumes the per-mode loss gap `n'^4 delta`. It does not prove cube-coverage counting or the model-level per-cube prediction bound. The valid report instantiation at `m = 1/2` is `delta = 1 - m^2 = 3/4`; `15/16` is retained only as the exact value of `1 - (1/2)^4`.
3. `compression_frontier` / `complement_floor` formalize the quadratic-form block algebra, not the operator-theoretic proof that `L'`, `Q`, `P`, `T_c` commute with the gauge average or the identity `lambda_min^perp <= 1` for the actual lattice operator; those remain inherited earlier report proofs.
4. The certificate verifies rational brackets and witnesses for the 2D Z2 `2x2 -> 1x1` toy and the two-line toy re-enumeration; it does not verify the twisted-flux-sector table or the `4x4 -> 2x2` frontier (outside this lane's claim; earlier report clean-rerun manifest covers the seed scripts).
5. Actual 4D SU(2) Wilson `(H2)`, `(H1)`, `BP_loc`, `E/FVC`, `(X_avg)`, `(BL)`, UV-wing, mass gap: all `OPEN`.

# 5. Reproduction

From the working directory (Lean toolchain binary path shown explicitly):

```sh
# Lean compile + axiom audit
~/.elan/toolchains/leanprover--lean4---v4.37.0-rc2/bin/lean -o H2Core.olean H2Core.lean
LEAN_PATH=. ~/.elan/toolchains/leanprover--lean4---v4.37.0-rc2/bin/lean AxiomAudit.lean

# exact rational certificate (266 PASS / 0 FAIL)
python3 certify.py

# code-level token scan
python3 lean_scan.py
```

# 6. Labels (final)

- **`PROVED` (Lean 4 kernel-checked):** the 14 main audited declarations of `H2Core.lean` (47 declarations total), standard axioms only, no `sorry`/new axioms.
- **`PROVED` (certified exact computation):** all 266 checks in `certify.py` (`certify.log`), including the independent earlier report exact finite-space floor/frontier brackets and toy tightness.
- **`COUNTEREXAMPLE` (inherited report erratum, absorbed):** earlier report model claim `||P_x phi||^2 <= m^4` / `BP_loc(n',15/16)`; exact witness `1/10 > 1/16`, corrected ceiling `m^2`, corrected rate `1 - m^2 = 3/4` at `m = 1/2`.
- **`OPEN`:** actual 4D SU(2) Wilson `(H2)_diag`, `(H2)`, `(H1)`, `BP_loc`, `(X_avg)`, `(BL)`, UV-wing witnesses, continuum existence/mass gap, Clay.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
