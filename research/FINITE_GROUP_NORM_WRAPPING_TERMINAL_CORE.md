# Formalized finite-group norm, wrapping, and terminal-landing core for constructive RG

## Integrator card

- **Exact claims/labels.**
  1. **Weighted character-norm core and nonabelian Q8 counterexample** (`PROVED` finite exact; `COUNTEREXAMPLE` in the finite-group single-site model class): kernel-checked four-term weighted-ℓ¹ Cauchy-Schwarz certificate; Q8 character orthonormality over all 25 pairs, exact class-function coefficients `[0,-1/2,0,1/2,-1/2]`, unweighted character ℓ¹ norm `3/2`, Plancherel `48/64=6/8=3/4`, positive normalized densities `f_±=1±φ/20` (integer numerators all positive, total `160=8·20`), rational feasibility `e^{5/2}/20≤5/8` and contradiction constants `3/20<L·(3/2)` vs `(5/4)·e^{-5/2}<3/20`, and weighted `w=1/2` norm `3/4≤1` (with `Σw²=1`).
  2. **Sharp wrapping lemma, ratio form** (`PROVED` rational/algebraic): if `|a|≤M` and `|b|≤16qM`, then `|16a-b|≤16(1+q)M`; `16(1+q)≤17 ⇔ q≤1/16`; universal `≤32` for `q≤1`; exact attainment at `(a,b)=(M,-16qM)` and at `q=1`; for every rational `c<32` there is `q∈[0,1]` with `c<16(1+q)`; rational `n0^crit` cores for factor `32` (`n=19` fails, `n=20` passes at `C=c=a=1`).
  3. **Terminal-landing finite-sum envelope algebra** (`PROVED` rational/algebraic): for every finite nonnegative rational weight list, `q≤s²≤m q` (`s=Σa_i`, `q=Σa_i²`, `m=length`), sharp at rank 1 (`q=s²`) and equal weights (`m=2,4` formalized: `s²=m q`); exact sharp rank-2 certificate `2x−x²/(1−x/2)²−1/4097 = 201277441/4504149265747968>0` at `x=1/8192`; `2·(1/8194)=1/4097` and `2/8192−1/4097=1/16781312>0`.
  4. **Audit** (`PROVED` finite/source audit): Init-only Lean module with 50 kernel-checked theorems (41 standard-axiom, 9 axiom-free) and 14 definitions; zero `sorry`, zero custom `axiom`, zero `native_decide`/`unsafe`/`implemented_by`/`extern`/`opaque`; `#print axioms` shows only `[propext, Classical.choice, Quot.sound]` or no axioms for every theorem; independent pure-stdlib certificate `PASS=53 FAIL=0`; source/axiom/statement audit `PASS=26 FAIL=0`.
- **Scope.** Rational, finite-table, and finite-sum algebra only. The Q8 statement is a counterexample in the finite-group single-site (0-dimensional terminal-density) model class; it is **not** an actual 4D SU(2) Wilson theorem. Actual-Wilson `(CF)_SN`, `(UCA*)`, `(CB0)/(CB1)`, `(UPT)`, `E`, spin-network global sign / closed-support positivity, the mass gap, and Clay remain `OPEN`.
- **Constants.** `3/2` (Q8 ℓ¹ norm), `3/4≤1` (weighted norm), `e<2.72`, `e>2.7`, `(2.72)^5<625/4`, `(2.7)^5>625/9`, `log(21/19)>1/10`, `3/20`, `5/4`, `3/25`, `1/16`, `17`, `32`, `2/137`, `19`, `20`, `1/8192`, `1/8194`, `1/4097`, `1/16781312`, `50311169/1125899856515072` (seed rank-2 certificate cited), `201277441/4504149265747968` (sharp envelope certificate), `48/64=6/8`.
- **Files.** `lean/C10Core.lean` (Init-only core), `lean/AxiomAudit.lean` (axiom prints), `cert.py` (independent pure-stdlib certificate), `audit.py` (source/axiom/log/statement audit), `gen_axiom_audit.py`, `logs/c10core_compile.log`, `logs/axiom_audit.log`, `logs/cert.log`, `logs/audit.log`, `REPORT.md`.
- **One-line public summary.** A kernel-checked finite/rational core for the campaign's nonabelian Q8 character-norm counterexample, weighted-ℓ¹ contraction, sharp 17-versus-32 wrapping lemma, and terminal-landing envelope algebra, with an independent exact certificate and axiom/statement audit.
- **Opening exploited.** Prior campaign seeds: the Q8 nonabelian `(UCA*)⇏(CF)_SN` counterexample and weighted character-norm contraction; the sharp terminal-landing trace/purity envelope and corrected `X/ψ` thresholds; the exact wrapping lemma and `32` versus `17` constant condition; the prior Init-only Lean core and independent rerun template; the Möbius negative boundary-support ledger (scope boundary only, not formalized here).
- **Ledger item moved.** Primary: **UCA*/nonabelian character-basis and weight thresholds; exact norm contraction**. Secondary: **cumulant/norm specification, wrapping lemma sharp constants (17 vs 32), uniform step-control arithmetic**. Supporting: **RG map / terminal-landing `(CB0)/(CB1)` rational/algebraic core**, with finite-group exact checks for the finite-group/SU(2) exact-check and weighted spin-network-norm lanes.

---

## 1. Opening exploited and exact new content

The seed reports contained exact finite/rational claims around the constructive-RG bridge but no kernel-checked formalization of the nonabelian Q8 norm obstruction, the sharp ratio form of the wrapping lemma, or the finite-sum terminal-landing envelope algebra. This package formalizes those cores in Lean 4 `Init` only (pinned toolchain `v4.37.0-rc2`), without Mathlib, any `sorry`, custom axiom, or `native_decide`, and independently re-derives every finite number in a pure-stdlib Python certificate.

Three seed facts drive the formalization:

1. **Q8 obstruction (finite-group character-basis/norm lane).** For `Q8={±1,±i,±j,±k}⊂SU(2)`, the class function `φ=(-1,1,-1,0,1)` on classes `({1},{-1},{±i},{±j},{±k})` has character-basis coefficients `(0,-1/2,0,1/2,-1/2)`, unweighted nontrivial ℓ¹ norm `3/2>1=‖φ‖∞`, while the explicit normalized weights `w_ρ=1/2` on the four nontrivial irreps satisfy `Σw_ρ²=1` and `‖φ‖_{CF,w}=3/4≤1`. The densities `f_±=1±φ/20` are positive and normalized and satisfy the `(UCA*)` KP clause at `a=5/2`, `θ*=5/8=a/4`, yet cannot both satisfy unweighted character-basis `(CF)_SN` with any fixed positive reference: subtracting gives character ℓ¹ norm `L·3/2` with `L=log(21/19)>1/10`, i.e. `>3/20`, while the budget forces `≤(a/2)e^{-a}=(5/4)e^{-5/2}<3/20`.
2. **Sharp wrapping lemma (wrapping-constant lane).** Writing `q=e^{-c a n_0}∈(0,1]` and `M=C n_0^4 q`, the bounds `|ε_{n_0}|≤M`, `|ε_{2n_0}|≤16 q M` give `|16ε_{n_0}−ε_{2n_0}|≤16(1+q)M≤32M`; the older factor `17` is valid iff `q≤1/16` and `32` is attained at `q=1`, `ε_{n_0}=M`, `ε_{2n_0}=-16M`.
3. **Terminal-landing envelope algebra (terminal-landing lane).** For excited weights `a_i≥0`, `s=Σa_i`, `q=Σa_i²`, `m=#{a_i>0}`, one has `q≤s²≤m q`; since `ψ=2log(1+s)−log(1+q)` and `X=log(1+s)`, this yields the sharp envelope `g(X)≤ψ≤h_m(X)`, with equality at rank 2 (`m=1`) and at `m` equal weights. The exact rank-2 separation at `X=1/8192` is certified by the rational lower bound `2x−x²/(1−x/2)²−1/4097=201277441/4504149265747968>0`.

What is new here: (i) Lean theorem `q8_orth`, `q8_coeff_nums`, `q8_l1_num`, `q8_sq_num`, `q8_fplus_pos`, etc., and the rational contradiction core; (ii) Lean `wrap_ratio_bound`, `wrap_17_iff`, `wrap_32_iff`, `wrap_attainment`, `wrap_sharp_32`, `wrap_no_constant_below_32`, and `n0crit20_32_rational_core`/`n0crit19_32_fails`; (iii) Lean `terminal_envelope_algebra`, equality sharpness theorems, and `rank2_sharp_envelope_certificate`; (iv) an independent `cert.py` with `PASS=53 FAIL=0`; (v) `audit.py` source/axiom/statement audit `PASS=26 FAIL=0`.

## 2. Weighted-ℓ¹ contraction and Q8 counterexample (character-norm lane)

### 2.1 General finite inequality formalized

In `lean/C10Core.lean`:

- `sq_nonneg_rat : 0 ≤ x*x`.
- `cs2` and `cs4`: the Lagrangian identity consequence
  `(Σ_{i≤n} w_i a_i)² ≤ (Σ_{i≤n} w_i²)(Σ_{i≤n} a_i²)` for `n=2` and `n=4`, proved from explicit nonnegative squares `Σ_{i<j}(w_i a_j−w_j a_i)²≥0`.
- `weighted_l1_contraction_4`: the absolute-value weighted form `(Σ w_i|x_i|)²≤(Σw_i²)(Σ|x_i|²)`.

For finite groups, Plancherel gives `Σ_ρ|a_ρ|²=(1/|G|)Σ_g|f(g)|²≤‖f‖∞²`, hence any weights with `Σ_{ρ≠1}w_ρ²≤1` give `‖f‖_{CF,w}≤‖f‖∞`. For Q8's four nontrivial irreps, `w=1/2` has `Σw²=1`; the exact coefficient-vector check gives `Σa²=3/4≤1` and weighted ℓ¹ norm `3/4≤1`.

### 2.2 Q8 finite table and exact rational core

`C10Core.lean` encodes Q8 class sizes `[1,1,2,2,2]`, all five irreducible characters (four 1D characters and the 2D fundamental SU(2) spin-1/2 restriction `[2,-2,0,0,0]`), and `φ=[-1,1,-1,0,1]` as integer/rational tables. All finite computations are discharged by kernel `decide` over `Int` (never `native_decide`):

- `q8_orth : q8OrthI = true` - all 25 character pairs satisfy `Σ_i |C_i|χ_ρ(C_i)χ_σ(C_i)=8δ_{ρσ}`.
- `q8_coeff_nums : q8CoeffNums = [0,-4,0,4,-4]` (numerators over 8).
- `q8_l1_num : sum |·| = 12`; `q8_l1_value : 12/8 = 3/2`.
- `q8_sq_num : sum (·)² = 48`; `q8_phi_sq_num : 6`; `q8_plancherel_value : 48/64 = 6/8`.
- `q8_mean_num : 0`; `q8_mean_value : 0/8=0`.
- `q8_fplus_pos`, `q8_fminus_pos`: all five integer numerators of `20·f_±` are positive; `q8_fplus_norm`, `q8_fminus_norm`: weighted numerators sum to `160=8·20`.
- `q8_weighted_le_sup : (1/2)·(12/8) ≤ 1`; `q8_norm_weight_sq_sum : 4·(1/2)·(1/2)=1`.

The rational feasibility/contradiction core is formalized scalarly:

- `logLb := 2·(1/20+(1/20)³/3+(1/20)⁵/5)` (partial lower bound for `log(21/19)`); `logLb_gt_one_tenth : logLb>1/10`; `q8_diff_lower : 3/20 < logLb·(3/2)`.
- `e_upper_fifth : (272/100)^5 < 625/4` (from `e<2.72`, i.e. `e^{5/2}<25/2`, so `e^{5/2}/20<5/8`); `e_lower_fifth : (27/10)^5 > 625/9` (from `e>2.7`, i.e. `e^{5/2}>25/3`).
- `q8_budget_upper : (5/4)·(3/25)=3/20`; `q8_budget_contradiction : (5/4)·(3/25) < logLb·(3/2)`.

Together with the certified Taylor enclosures `e<2.72`, `e>2.7`, and the series lower bound `log(21/19)>logLb` (checked in `cert.py` with exact `Fraction` arithmetic and rigorous remainders), this yields the Q8 contradiction: `3/20 < L·(3/2) ≤ (a/2)e^{-a} = (5/4)e^{-5/2} < 3/20`. The transcendental implications themselves are not encoded in Lean's `Init` logic (no real exp/log); the Lean module formalizes the exact rational/series proxies, and `cert.py` verifies the Taylor/log bounds.

### 2.3 Independent certificate

`cert.py` constructs Q8 from an explicit quaternion multiplication table on the 8 elements (associativity over all 512 triples, inverses, nonabelianness, conjugacy-class sizes), evaluates characters on all 8 elements (not class-size shortcuts), and checks all coefficients, positivity/normalization, rational bounds, and weighted inequality: all pass. It also verifies the Lagrange/SOS identity exhaustively on a ternary grid in dimension 4 (`6561` vector pairs) and on sample grids for dimensions 2,3,5 plus the Q8 coefficient vector.

**Status change (character-basis/norm lane).** The finite-group Q8 obstruction and weighted contraction rational core are now kernel-checked (`PROVED` finite exact) and the Q8 counterexample is a formalized `COUNTEREXAMPLE` in its finite single-site class. Actual-Wilson `(CF)_SN`/`(UCA*)` remain `OPEN`; the SU(2) analytic counterexample and the general finite-`m` Plancherel theorem are sibling/standard results, not claimed as fully formalized here.

## 3. Sharp wrapping lemma (wrapping-constant lane)

In `C10Core.lean` (`wrapFactor q := 16(1+q)`):

- `wrap_ratio_bound`: if `−M≤a≤M` and `−16qM≤b≤16qM`, then `−wrapFactor q·M ≤ 16a−b ≤ wrapFactor q·M`.
- `wrap_17_iff : wrapFactor q ≤ 17 ↔ q ≤ 1/16`; `wrap_32_iff : wrapFactor q ≤ 32 ↔ q ≤ 1`.
- `wrap_17_bound` (for `M≥0`, `q≤1/16`) and `wrap_32_bound` (for `M≥0`, `q≤1`): explicit `±17M` and `±32M` interval bounds.
- `wrap_attainment (M q) : 16M−(−16qM)=wrapFactor q·M`; `wrap_sharp_32 (M) : 16M−(−16M)=32M`; `wrap_no_constant_below_32 (c)` (`c<32`): `∃q∈[0,1], c<wrapFactor q`.
- `n0crit20_32_rational_core : 32·20⁴·137 ≤ 2·(27/10)²⁰`; `n0crit19_32_fails : 2·(272/100)¹⁹ < 32·19⁴·137`.

`cert.py` checks the same constant structure (`wrap(1/16)=17`, `wrap(1)=32`, attainment examples, no constant below 32) and the `n_0^crit` rational cores for both `17` (`n=18` fail, `n=19` pass) and `32` (`n=19` fail, `n=20` pass), plus `e^{-19}≤1/16` via `16·10¹⁹<27¹⁹`.

**Status change (wrapping-constant lane).** The sharp rational wrapping theorem with exact condition `q≤1/16`, universal constant `32`, attainment/sharpness, and `n_0^crit` arithmetic is kernel-checked. The analytic substitution `q=e^{-c a n_0}` and KP/Mayer hypotheses remain part of the seed conditional chain; no actual-Wilson `(CF)_SN` estimate is claimed.

## 4. Terminal-landing finite-sum envelope algebra (terminal-landing lane)

In `C10Core.lean`:

- `list_sum_nonneg`, `sqsum_nonneg`, `shift_sq_identity` (`Σ(x_i−a)²=q−2as+ma²`), `sq_sum_le_length_mul_sqsum` (`s²≤m q` without sign assumptions, by induction using shifted squares), `sqsum_le_sq_sum_of_nonneg` (`q≤s²` for nonnegative entries).
- `terminal_envelope_algebra`: for every nonnegative rational weight list, `sqsum l ≤ l.sum² ∧ l.sum² ≤ length l · sqsum l`.
- `rank2_attains_lower : sqsum [s]=[s].sum·[s].sum`; `equal_weights_2_attains_upper` and `equal_weights_4_attains_upper`: `s²=m q` at equal weights.
- `rank2_sharp_envelope_certificate`: `2x−x²/(1−x/2)²−1/4097 = 201277441/4504149265747968` at `x=1/8192`; `rank2_sharp_envelope_pos`; `cb1_linear_slack`: `2·(1/8194)=1/4097` and `2/8192−1/4097=1/16781312`.

`cert.py` additionally checks the envelope algebra on samples and a 5^1+5^2+5^3+5^4 grid, sharpness at rank 1 and equal weights `m=2..5`, both rational certificates (`50311169/1125899856515072` and `201277441/4504149265747968`), the CB1 identities, and high-precision `Decimal` diagnostics (`NUMERICAL`, 80-digit): `g(1/8192)>1/4097>g(1/8194)`, root `x_*≈1.2204796621382701×10^-4` with `m_*(x_*)=1`, `m_*(1/8192)≈0.25009<1`, and attainment at rank 2 and equal weights.

**Status change (terminal-landing lane).** The finite-sum algebraic core `q≤s²≤m q`, sharp equality cases, and the sharp rational `(CB1)` constants are kernel-checked. The analytic `log`/`exp` envelope theorem from the seed report is not re-proved in `Init`-only Lean; its algebraic inequalities and numerical values are certified here, and the actual-Wilson `(CB0)/(CB1)` remains `OPEN`.

## 5. Axiom, `sorry`, and statement-fidelity audit

`audit.py` scans `lean/C10Core.lean` after stripping comments: imports are exactly `["Init"]`; zero occurrences of `sorry`, `admit`, `axiom`, `native_decide`, `unsafe`, `implemented_by`, `extern`, `opaque`, or `Mathlib`. It parses `logs/axiom_audit.log` and requires every theorem in the source to appear with axiom set either empty or exactly `{propext, Classical.choice, Quot.sound}`. It verifies `logs/c10core_compile.log` is empty (zero errors), `logs/cert.log` has zero failures and `SUMMARY: PASS=53 FAIL=0`, and spot-checks key constants and the explicit scope guard. Result: `SUMMARY: PASS=26 FAIL=0` in `logs/audit.log`; `logs/axiom_audit.log` covers all 50 theorems (41 with `[propext, Classical.choice, Quot.sound]`, 9 with no axioms).

Statement-fidelity table:

| Claim | Formalized content | Fidelity / residual gap |
|---|---|---|
| Q8 `(UCA*)⇏(CF)_SN` | Finite Q8 table orthonormality, coefficients `[0,-4,0,4,-4]/8`, ℓ¹ `3/2`, Plancherel, positivity/normalization of `20f_±`, weighted `3/4≤1`; rational `logLb`, `e` fifth-power bounds, budget contradiction | Exact finite/rational core is kernel-checked; Taylor enclosures `e<2.72`, `e>2.7`, `log(21/19)>logLb` and the final analytic substitution are checked in `cert.py`/report, not in Lean `Init` (no exp/log). Scope is finite single-site Q8, not 4D Wilson. |
| Weighted ℓ¹ contraction | `cs2`, `cs4`, `weighted_l1_contraction_4` (absolute values) | General `m`-term Cauchy-Schwarz is standard; Lean proves explicit 2- and 4-term SOS identities (4 suffices for Q8's four nontrivial irreps). `cert.py` exhaustively checks dim 4 grid and sample dims 2,3,5; no claim of a general-`m` Lean theorem. |
| Sharp wrapping 17 vs 32 | Ratio bounds, `↔` conditions, universal 32, attainment, no `c<32`, `n0crit` cores for factor 32 (`19` fail, `20` pass) | Fully rational/algebraic; analytic `q=e^{-can0}` substitution is definitional, no exp/log in Lean. |
| Terminal envelope | `q≤s²≤m q` for all finite nonnegative lists; rank-1/equal-weight sharpness; sharp rank-2 rational certificate; CB1 slack | Analytic `g≤ψ≤h_m` via `log` monotonicity is seed theorem not re-proved in `Init`; Lean formalizes the exact algebraic core and rational certificates. `Decimal` values are `NUMERICAL`, not proofs. |
| Möbius negative boundary supports / closed-support positivity | Not formalized here; consumed only as scope boundary from seed ledger | Remains `OPEN` for closed lattice-embeddable supports; sibling computation lanes own it. No overclaim. |

## 6. Reproduction

From the package directory (pure `Init` toolchain `leanprover/lean4:v4.37.0-rc2`):

```sh
lean -o lean/C10Core.olean lean/C10Core.lean            # empty log = 0 errors
python3 gen_axiom_audit.py                             # writes lean/AxiomAudit.lean
LEAN_PATH=lean lean lean/AxiomAudit.lean > logs/axiom_audit.log
python3 cert.py > logs/cert.log                        # SUMMARY: PASS=53 FAIL=0
python3 audit.py > logs/audit.log                      # SUMMARY: PASS=26 FAIL=0
```

If the Lean CLI writes no `.olean` by default, use the pinned `lake env lean` in a workspace with an `Init`-only project or pass `-o`; the source has only `import Init`. `cert.py` uses only `fractions`, `decimal`, `itertools`, `math`; reads no files; deterministic. `audit.py` reads only files inside this package directory.

**Final labels.** Rational/finite/Lean formalized cores and independent exact checks: `PROVED` finite exact (kernel-checked where stated, `Fraction`-certified for Taylor/Decimal-adjacent bounds). Q8 obstruction: `COUNTEREXAMPLE` in the finite single-site model class. Actual 4D SU(2) Wilson `(CF)_SN`, `(UCA*)`, `(CB0)/(CB1)`, `(UPT)`, `E`, spin-network global sign / closed-support positivity, mass gap, Clay: `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
