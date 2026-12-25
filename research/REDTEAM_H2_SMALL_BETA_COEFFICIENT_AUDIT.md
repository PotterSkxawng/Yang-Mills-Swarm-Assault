# earlier report - Red-team audit of C08-L4 and C08-L1: corrected small-beta single-link coefficient `3/(16 n')`, surviving four-block compression, and scope ceiling

## Integrator card

- **Slot / role:** earlier report, Adversarial/Red-Team 1 (X1), Campaign C08.
- **Ledger items moved:** C08-L4 (primary: gauge-compression kernels, full-vs-gauge-invariant H2, universal `lambda_min^perp` bounds); C08-L1 (secondary: actual-Wilson `(H2)_diag` and `(H2)` on gauge-invariant/full space at `beta_W > 0`).
- **Exact claims and labels:**
  1. **ERRATUM / `COUNTEREXAMPLE` (finite-volume perturbative algebra + exact combinatorics):** earlier report Theorem 2(3), its integrator card, and §5 display as an asymptotic equality and call "sharp" the single-link coefficient `3/(4 n'^4)`. The exact coefficient is **`3/(16 n')`**. For a fixed link at a cube corner the leading term is `||P'_x f||^2 = (3/16) beta_W^2 + O(beta_W^3)`, not `(3/4) beta_W^2`; the factor `4` comes from replacing the Haar mean `E|tr A|^2 = 1` by the pointwise maximum `4`. The total crossing incidence over all cubes containing the link is `3 n'^3` (not `3`), so the Rayleigh quotient is `1 - 3 beta_W^2/(16 n') + O(beta_W^3)`.
  2. **CONFIRMED (`PROVED`, same scope):** earlier report §5.1 coefficient `3/(16 n')`, its comparison `3/(16 n') > 3/(4 n'^4)` for `n' >= 2`, and the corrected floor lower bound `C_A^{min,full} >= 1/lambda_min^perp >= 1/rho = 1 + 3 beta_W^2/(16 n') + O(beta_W^3)`. Minor wording flags on earlier report: "strongest finite-volume lower bound" holds for the single-link trial family, not as a proved global optimum; "no uniform lower bound at `beta_W>0` along tori/towers" is `OPEN`, not a proved non-existence statement; the factor-4 slip is a pointwise-vs-Haar average error, not a failure of the Weingarten identity `int tr(U)tr(UA)dU = (1/2)tr A`.
  3. **SURVIVES (`PROVED`, finite-dimensional/operator algebra + finite-volume small-coupling perturbation):** earlier report Theorem 1 four-block full-space H2 criterion; product-Haar union counts and `beta_W=0` gaps; bounded-density operator-norm continuity; and the main Theorem 2 conclusion that on every fixed legal 4D torus there is `beta_1>0` such that for `0<beta_W<beta_1` actual 4D SU(2) Wilson satisfies gauge-invariant H2 at `C_A'=(n'+1)/(n'+2)<1`, `C_B'=3/2` and full-space H2 for every fixed `C_A>1`, `C_B>1`, with `C_A^{min,full}(beta_W)>1>C_A^{min,gi}(beta_W)`. Only the displayed coefficient/floor constant in Theorem 2(3) needs replacement; the strict-separation conclusion survives because `3/(16n')>0`. No circularity found; `beta_1`, `C_A`, `C_B` are not uniform in torus or cube size.
  4. **SURVIVES (`PROVED`, finite algebra / finite toy):** earlier report four-block counterexample to earlier report's two-block theorem, the universal upper bound `lambda_min^perp <= 1` (all full-space H2 pairs need `C_A >= 1`), and the exact 2D Z2 `2x2->1x1` tables as finite-toy values; earlier report's erratum that earlier report's displayed `C_B^{min,full}(2)` values are gauge-invariant values stands.
  5. **`OPEN`:** actual 4D SU(2) Wilson H2/(H2)_diag for all `beta_W>0` and all tori with uniform constants; uniform lower bound on `lambda_min^perp(beta_W,L,n')`; whether the `W`-block dominates the full-space frontier for actual Wilson; weak-coupling/continuum/mass-gap claims.
- **Scope:** exact 4D cube-plaquette incidence enumeration, exact rational SU(2) Weingarten/Haar moments, finite-dimensional operator/decomposition algebra, and finite-volume small-coupling perturbation theory. No uniform-in-torus or all-coupling actual-Wilson theorem is claimed.
- **Constants:** correct single-link coefficient `3/(16 n')` (`3/32, 1/16, 3/64, 1/32, 3/128` at `n'=2,3,4,6,8`); corner-cube norm `(3/16) beta_W^2`; earlier report reported `3/(4 n'^4)` (`3/64, 1/108, 3/1024, 1/1728, 3/16384`); ratio correct/old `n'^3/4` (`2, 27/4, 16` at `n'=2,3,4`); crossing incidences per fixed link `3 n'^3`; cubes with 3 crossing plaquettes `n'`; qualifying pairs per cube `12 n'^3`.
- **Files:** `the working archive report/{CLAIM.md,REPORT.md,checks.py,checks.log,seed_W39-152_checks.log}`. `checks.log`: **105 PASS / 0 FAIL** (exit 0, pure Python 3 stdlib); `seed_W39-152_checks.log`: independent rerun of earlier report `checks.py` gives **44 PASS / 0 FAIL**.
- **One-line public summary:** A red-team recount and exact SU(2) moment calculation refutes the displayed `3/(4 n'^4)` single-link small-coupling coefficient and confirms the sharp `3/(16 n')` drop, while the four-block compression criterion, finite-torus small-coupling H2 theorem (with corrected constant), and the OPEN scope of uniform actual-Wilson H2/(H2)_diag survive.
- **Opening exploited:** earlier report REPORT (Theorem 1, Theorem 2(3), claimed `3/(4 n'^4)` coefficient), earlier report REPORT (claimed `3/(16 n')` correction and four-block audit), earlier report Theorem 1 and the C08 ledger/dossier chain.
- **Ledger status change:** C08-L4/C08-L1 get an explicit inherited-claim erratum and repaired constant (`3/(16n')` replacing `3/(4n'^4)`); four-block criterion and finite-volume small-beta actual-Wilson H2 survive with corrected constant; all uniform/all-coupling actual-Wilson targets remain `OPEN`.

---

## 1. Setting, conventions, and source fidelity

Use the One Cube fine-lattice convention (as in earlier report, earlier report, earlier report): `Lambda_M = (Z/MZ)^4`, `M=2L`, `b=2`, `n'=2n` even, `L >= 2n+4` (legal tori). A fine cube `V_x` is the set of links whose **base point** lies in `x + [0,n')^4`; hence `V_x` contains `n'^4` links of each direction and each fixed link belongs to exactly `n'^4` translates `V_x`. `P'_x = E_mu[ . | sigma(links outside V_x)]` and

\[
L' = n'^{-4}\sum_x (I-P'_x),\qquad E'_{n'}(f)=\langle f,L'f\rangle_\mu .
\]

The Wilson measure is `dmu_beta(U)=Z(beta)^{-1} exp((beta_W/2) sum_p chi_{1/2}(U_p)) dU` on SU(2) links, `chi_{1/2}(U)=tr U`. The single-link trial is `k_e(U)=chi_{1/2}(U_e)-mu_beta(chi_{1/2}(U_e))`. Center symmetry `U -> -U` on all links makes `mu_beta(chi_{1/2}(U_e))=0` identically, so `k_e=chi_{1/2}(U_e)` on mean-zero functions. As in earlier report, for `b=2` every fine link has an odd vertex endpoint; averaging over odd-vertex gauge transformations fixing the coarse map `c` kills `k_e`, and `E[k_e|c]=0`, so `k_e in K_g = A'^perp cap ker U^*`.

## 2. Exact small-beta coefficient: derivation and erratum

### 2.1 Conditional-expectation expansion

Let `e=(0,dir 0)` be fixed, and let `V_x` be a cube containing `e`. Expand the conditional expectation `P'_x k_e = E_mu[k_e | outside V_x]`. Because `E_Haar[k_e | outside]=0`, the first nonvanishing term is

\[
P'_x k_e = \frac{\beta_W}{2}\sum_{p\ni e} E_{\rm Haar}\big[(\mathrm{tr}\,U_e)\,\mathrm{tr}(U_p)\,\big|\,\text{links outside }V_x\big] + O(\beta_W^2).
\]

A plaquette `p` containing `e` contributes at order `beta_W` only if **all three other links of `p` lie outside `V_x`**. Indeed:

- if `p` is entirely inside `V_x`, integrating the three other inside links in `tr(U_p)` gives zero (each appears once in a trace of a product of Haar links);
- if `p` has `e` plus at least one other inside link, the exact SU(2) Weingarten integral first replaces `tr(U_e) tr(U_e A)` by `(1/2) tr A`, and then the remaining inside link appears once in `tr A` and averages to zero;
- the denominator `E_Haar[exp((beta_W/2)sum_p tr U_p) | outside]` contributes only at higher order to the order-`beta_W` term.

For each contributing plaquette `p`, `A_p` is the product of its three other (exterior) links, a product of independent outside links. The exact SU(2) identity is

\[
\int_{SU(2)} \mathrm{tr}(U)\,\mathrm{tr}(UA)\,dU = \frac12\,\mathrm{tr}\,A
\]

(checked on `A=I`: both sides equal `1 = E|tr U|^2`). Hence

\[
P'_x k_e = \frac{\beta_W}{4}\sum_{p\in Q(x,e)} \mathrm{tr}\,A_p + O(\beta_W^2),
\]

where `Q(x,e)` is the set of qualifying plaquettes through `e` with the other three links outside `V_x`.

### 2.2 Norm per plaquette and cross terms

For a product `A` of independent Haar links, `tr A` is a Haar matrix coefficient of the fundamental representation, so `E|tr A|^2=1`. Therefore each qualifying plaquette contributes

\[
\Big\|\frac{\beta_W}{4}\mathrm{tr}\,A_p\Big\|_2^2 = \frac{\beta_W^2}{16}E|\mathrm{tr}\,A_p|^2 = \frac{\beta_W^2}{16}.
\]

Distinct qualifying plaquettes at the same cube have distinct 3-link exterior sets (checked exhaustively for representative cubes at `n'=2,3,4` in `checks.py` §A), and any exterior link appearing in only one trace integrates to zero; hence cross terms vanish at order `beta_W^2` and

\[
\|P'_x k_e\|_2^2 = \frac{\beta_W^2}{16}\,|Q(x,e)| + O(\beta_W^3).
\]

This also identifies earlier report's `(3/4) beta_W^2` corner value: `3 * (1/4)^2 * 4 = 3/4` replaces the Haar mean `E|tr A|^2=1` by the pointwise maximum `|tr A|^2 <= 4`. Equivalently, `E|tr U|^4 = 2 < 4`, so `tr U` is not a.s. unimodular of trace magnitude 2; the pointwise value 4 cannot be used.

### 2.3 Exact incidence count

Write a cube containing `e=(0,dir 0)` as `x=-a` with `a in {0,...,n'-1}^4` (so `0` has relative coordinate `a` in the cube). There are `n'^4` such cubes. Let `j in {1,2,3}` be a transverse direction. Of the two plaquettes through `e` in the `(0,j)` plane:

- the plaquette based at `0` contains links based at `0` and `e_0`, which lie in `V_x` at least for the `(0,dir j)` link when `0 in V_x`; it cannot be qualifying;
- the backward plaquette based at `-e_j` has other link bases `-e_j` (directions `0` and `j`) and `e_0-e_j` (direction `j`). These are all outside `V_x` if and only if `a_j=0`; if `a_j>=1`, `-e_j` is in `V_x`.

Thus `|Q(x,e)| = #{j=1,2,3 : a_j=0}`. Summing over all `a`:

\[
\sum_{x\ni e}|Q(x,e)| = 3\,n'^3,
\]

because for each `j`, `a_j=0` leaves `n'` choices each for `a_0` and the other two transverse coordinates. The corner cube `x=0` (`a=0`) has `|Q|=3`; in fact there are `n'` cubes (`a_1=a_2=a_3=0`, arbitrary `a_0`) with `|Q|=3`.

### 2.4 Rayleigh quotient and floor

Since `P'_x k_e=k_e` for cubes `e not in V_x` and `(I-P'_x)` is an orthogonal projection,

\[
\langle k_e,L'k_e\rangle_\mu
=\|k_e\|_\mu^2 - n'^{-4}\sum_{x\ni e}\|P'_x k_e\|_\mu^2
=\|k_e\|_\mu^2 - n'^{-4}\frac{\beta_W^2}{16}(3 n'^3) + O(\beta_W^3).
\]

Also `||k_e||_mu^2 = Var_mu(tr U_e) = 1+O(beta_W^2)` (the mean is exactly zero by center symmetry and the first correction to `E|tr U_e|^2` vanishes by the same center parity). Dividing by `||k_e||^2`:

\[
\rho(\beta_W):=\frac{\langle k_e,L'k_e\rangle_\mu}{\|k_e\|_\mu^2}
=1-\frac{3}{16 n'}\beta_W^2+O(\beta_W^3).
\]

Because `k_e in K_g subset A'^perp`, `lambda_min^perp <= rho(beta_W)`, and every full-space H2 pair obeys

\[
C_A\ge\frac{1}{\lambda_{\min}^{\perp}}
\ge\frac{1}{\rho(\beta_W)}
=1+\frac{3}{16 n'}\beta_W^2+O(\beta_W^3).
\]

### 2.5 Adjudication table

| `n'` | earlier report claimed `3/(4n'^4)` | Correct `3/(16n')` | ratio correct/old `= n'^3/4` |
|---:|---:|---:|---:|
| 2 | `3/64` | `3/32` | 2 |
| 3 | `1/108` | `1/16` | 27/4 |
| 4 | `3/1024` | `3/64` | 16 |
| 6 | `1/1728` | `1/32` | 54 |
| 8 | `3/16384` | `3/128` | 128 |

The ratio is `>1` for every legal `n'>=2`, so the corrected drop is strictly larger and the corrected floor lower bound strictly stronger. For example at `n'=2`, earlier report's `1+3 beta_W^2/64` is replaced by `1+3 beta_W^2/32`. earlier report's `3/(16n')` and its comparison with `3/(4n'^4)` are confirmed.

## 3. What survives in earlier report (and what must be corrected)

1. **Four-block criterion (Theorem 1) - `PROVED`:** the decomposition `L^2(mu')=U A'^c ⊕ H_perp ⊕ W ⊕ K_g`, the block table (`Q`, `P`, `T_c`), and the Schur-complement criterion (2.1)/(2.2) are correct finite-dimensional operator algebra. The two-block formula `S_full <=> S_gi ∧ C_A >= 1/lambda_min^perp` is false as a general theorem; earlier report's exact 1D Z2 counterexample and 2D `W`-floors stand.
2. **Product-Haar counts and `beta_W=0` gaps - `PROVED`:** `n'^4` cubes per link; single-link union `n'^4`; pair union `n'^3(n'+1)`; L-shape plaquette union `n'^3(n'+2)`; minimal nonconstant gauge-invariant eigenvalue `1+2/n'`; the full-space and gauge-invariant gap formulas at `beta_W=0` are positive for `C_A,C_B>1` and for `C_A'=(n'+1)/(n'+2)<1, C_B'=3/2`. `checks.py` §D independently verifies the counts and gap rational arithmetic for `n'=2,3,4,6,8`.
3. **Continuity to positive coupling - `PROVED`:** on a fixed finite torus `rho_beta -> 1` in `L^infty`; conjugation by bounded positive density makes conditional expectations and `L'`, `T_c` converge in operator norm; hence the `beta_W=0` gaps persist for `0<beta_W<beta_1`. No circularity: `rho_beta` is an explicit bounded density on a finite product space, and the argument does not assume H2 or weak coupling.
4. **Theorem 2 main conclusion - `PROVED` (finite volume, small beta):** on each fixed legal torus, gauge-invariant H2 holds at `C_A'<1, C_B'=3/2`, full-space H2 holds for every fixed `C_A>1, C_B>1` once `beta_W<beta_1(C_A,C_B)`, and `C_A^{min,full}(beta_W)>1>C_A^{min,gi}(beta_W)`. The last strict separation follows from `k_e in K_g` and `rho(beta_W)<1`; with the corrected coefficient `1-rho=3 beta_W^2/(16n')+O(beta_W^3)>0` remains true. What is false is the displayed asymptotic **equality** with `3/(4n'^4)`, the corner value `3/4 beta_W^2`, and calling `3/(4n'^4)` sharp. Theorem 2(3) should read `1 - 3 beta_W^2/(16n') + O(beta_W^3)` and the floor bound `1 + 3 beta_W^2/(16n') + O(beta_W^3)`.
5. **Scope:** all constants `beta_1`, `C_A`, `C_B` depend on the fixed torus and cube size; earlier report correctly states finite-volume/nonuniform scope. No all-`beta_W`, all-tori, uniform-constants, weak-coupling, continuum, or mass-gap claim is proved.

## 4. Audit of earlier report and remaining quantifier flags

- **Confirmed:** earlier report §5.1's Weingarten amplitude `beta/4`, per-plaquette norm `beta^2/16`, corner count `3`, total incidence `3n'^3`, coefficient `3/(16n')`, and comparison ratios `2,27/4,16` are all reproduced exactly by our independent enumeration and rational moments (`checks.py` §A-C). An independent rerun of earlier report `checks.py` from this slot passes 44/44 (`seed_W39-152_checks.log`). Its erratum on earlier report's `C_B^{min,full}(2)` values and its four-block repair are not disturbed by this audit.
- **Minor wording flag 1:** "the strongest finite-volume lower bound is `C_A^{min,full} >= 1/rho`" should read "the sharp lower bound from the single-link trial `k_e`" (we did not prove no other trial/vector gives a larger `beta_W^2` drop; in fact the single-link quadratic form is degenerate across single-link combinations at this order, and certifying global optimality over all `A'^perp` is not done here). The bound itself is valid.
- **Minor wording flag 2:** earlier report's statement that "there is no uniform lower bound at `beta_W>0` along tori/towers" is not proved by the exact finite toy or by volume-decaying density-ratio bounds; uniform positivity/uniform lower bound for actual 4D SU(2) Wilson `lambda_min^perp(beta_W,L,n')` is `OPEN`. Only the existence of a positive lower bound on each fixed finite torus at finite beta is proved.
- **Minor wording flag 3:** calling the factor-4 slip a "Weingarten error" is imprecise; the Weingarten constant `1/2` is correct. The error is substituting the pointwise bound `|tr A|<=2` (squared `4`) for the Haar average `E|tr A|^2=1`.
- **Quantifier ceiling:** earlier report's small-beta theorem is not a proof of C08-L1's uniform `beta_W>0`/all-tori `(H2)` or of dyadic `(H2)_diag`; the intermediate non-Wilson block-law lemma remains the precise missing step. earlier report's "ACTUAL-WILSON H2/H2_diag remain OPEN" at uniform level is confirmed.

## 5. Reproducible checks

`python3 the working archive report/checks.py > the working archive report/checks.log` (pure Python 3 stdlib, exact `Fraction`/integer arithmetic; exit 0) reports **105 PASS / 0 FAIL**:

| Section | Certified content |
|---|---|
| A | Exact 4D cube-plaquette incidence enumeration for `n'=2,3,4`: `n'^4` cubes per link; `3n'^3` qualifying incidences; per-cube closed form; corner count `3`; `n'` cubes with 3 qualifying plaquettes; `12n'^3` qualifying pairs per cube; distinct exterior link sets (cross terms vanish). |
| B | Exact SU(2) Haar moments and Weingarten arithmetic: `E|tr U|^2=1`, `E|tr U|^4=2`, amplitude `beta/4`, per-plaquette norm `beta^2/16`, corner norm `3beta^2/16`, and the `3/4` mismatch as `E|tr A|^2=4` substitution. |
| C | Coefficient bookkeeping for `n'=2,3,4,6,8,16`: correct `3/(16n')`, strict superiority over earlier report's `3/(4n'^4)`, ratio `n'^3/4`, listed-value correction. |
| D | Product-Haar union counts `n'^4`, `n'^3(n'+1)`, `n'^3(n'+2)`; minimal gauge-invariant eigenvalue `1+2/n'`; positive `beta_W=0` full and gauge-invariant gaps for `n'=4,6,8`. |
| E | Scope ceiling and strict-separation survival with corrected positive coefficient. |

The prior earlier report product-Haar/gap checks pass unchanged (its `checks.py` §C7 only checks the arithmetic identity `F(3,4n'^4)==v`, not the physics of the coefficient, so its PASS did not validate the value).

## 6. Ledger status

- **C08-L4:** not closed to actual-Wilson; exact finite-algebra/four-block/upper-bound `lambda_min^perp<=1` parts confirmed. New erratum E-earlier report records that the small-beta single-link floor constant inherited into earlier report is `3/(16n')` (not `3/(4n'^4)`); corrected lower bound `C_A^{min,full} >= 1+3 beta_W^2/(16n')+O(beta_W^3)`. Uniform positive lower bound at `beta_W>0` remains `OPEN`.
- **C08-L1:** finite-torus small-beta actual-Wilson H2 on `A'` and full `L^2` remains `PROVED` with corrected constant; all-`beta_W`/all-tori/uniform `(H2)` and `(H2)_diag` remain `OPEN`. No actual-Wilson counterexample or uniform proof is supplied.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
