# Borel t=2 red-team: exact normalized spin-combination no-go, constrained-toy audit, and quantifier repairs

**Role:** R1 Red-Team (adversarial audit) · **Wave:** report · **Date:** 2026-12-23
**Deliverables (all in `[internal archive]`):** this report; `checks.py` (pure Python 3 stdlib, exact `Fraction` arithmetic except explicitly marked `NUMERICAL`); `checks_output.txt` (deterministic run, exit 0).
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`. All toy/finite-support results are explicitly separated from actual 4D SU(2) Wilson statements.

---

## 0. Verdict at a glance

1. **Actual 4D SU(2) Wilson/H2 target remains `OPEN`; no breakthrough breakthrough.** Neither unconditional cancellation nor unconditional persistence of a `t=2` Borel branch in the exact finite-torus H2 forms is proved. The sharp obstruction is unchanged: legal-torus (`L >= 8`) real non-`{0,pi}` or complex critical value `A_C = 2`, atypical values at infinity, H2 nonlinear convolution/zero singularities (including accumulation at `2`), zero-mode/log separation, and uniform Stokes/all-chaos/large-cube inputs.
2. **Core exact finite-support algebra is independently certified (`PROVED`).** `C_{S_nu} = (-1)^{nu+1}/pi`, `D_{S_nu} = (1/4 - nu^2) C_{S_nu}`, `C(R_j) = ((-1)^{2j}-1)/pi`, `E_u(R_j) = 3/pi` (half-integer `j`) or `-8j(j+1)/pi` (integer `j`), the multi-spin derivative rule, the mixed cost-16 coefficients, and all corrected area arithmetic through area 14 / cost 16 reproduce by exact `Fraction` computation. All enumerated contributions through cost 16 remain negative.
3. **New exact algebraic result (`PROVED`, extension of the finite-support no-go to normalized ratios).** Every finite constant-coefficient linear combination `sum_{j>0} c_j R_j(z)` (`R_j = I_{2j+1}/I_1 = S_{2j+1}/S_1`, nonconstant spins `j>0`) with some `c_j != 0` has a `t=2` Borel branch. (Adding `c_0 R_0 = c_0` is an additive constant and changes nothing.) This closes the "separate monodromy argument needed" caveat for normalized linear combinations. The proof uses the exact Bessel identities `S_n = a_n(z) S_0 + b_n(z) S_1` with polynomials `a_n,b_n` (`deg a_n = n-2` for `n >= 2`): `R_j = b_n + a_n T`, `T = S_0/S_1`, whose Borel transform has `C_T = -2/pi`, `E_u(T) = 3/pi`. Finite combinations can cancel arbitrarily many leading log orders by choosing `B(z) = sum c_j a_{2j+1}(z)` with a high-order zero at `z=0`, but cannot remove the branch.
4. **Exact coefficients upgrade two previously numerical spin-combination limits (`PROVED`).**
   - `R_{1/2} - R_{3/2} = A(z) + B(z)T` with `B(z) = -24 z^2`; its leading singular term is `(96/pi) u^2 log u`, so `k^2 E_k -> -192/pi = -61.115498` (previous numerical `-61.1139`).
   - `5R_{1/2} - 6R_{3/2} + R_{5/2} = 20z - 480z^3 - 3840z^5 + 1920 z^4 T`; leading singular term `-(2560/pi) u^4 log u`, so `k^4 E_k -> 61440/pi = 19556.959407` (previous `~1.955e4`).
   Exact identity `R_1 + 4z R_{1/2} = 1` follows from `S_3 + 4z S_2 = S_1`; it explains why `z`-dependent coefficient combinations can become rational while constant-coefficient finite combinations cannot.
5. **Five concrete errata/repairs found in prior reports (`PROVED` corrections; non-load-bearing for the open headline):**
   - **Q2 accumulation example is wrong (`ERROR`).** The example singularity set `{1, -sqrt(2)}` in report §2.2 / report §3 explicitly contains the finite sum `1 + 1 = 2`, so it violates the very finite-sum exclusion `C2` it was meant to refute. **Repair:** use `{sqrt(2), -1}`; finite sums `m sqrt(2) - n` never equal `2` (irrationality; `m=0` gives `n=-2<0`), yet approach `2` arbitrarily closely (`|408 sqrt(2)-575-2| = 8.666e-4`). The qualitative Q2 repair (exclude `2` as a limit point / require analyticity in a neighborhood) stands.
   - **Factor-2 density typo in the double-well testbed (report §2; `BUG` in displayed formula).** The exact pushforward density for `A(x)=2(x^2-1)^2` is `rho(a) = 1/(4s)[1/sqrt(1+s)+1/sqrt(1-s)]`, `s=sqrt(a/2)`, not `1/(2s)[...]`; asymptotically `rho(a) ~ 1/(2 sqrt(2-a))`, not `1/sqrt(2-a)`. The Borel singular of `B I(t)` is `-(2-t)^{1/2}`, not `-2 sqrt(2-t)`. The quoted extracted limit `1/(2 sqrt(pi))` and lateral jump `sqrt(pi) beta^{-1/2}e^{-2 beta}` are consistent with the correct `c=1/2`; only the displayed density/Borel coefficient is doubled.
   - **Stale `-5008/pi` still appears in report line 33** (and old pre-correction drafts). Corrected area<=10 value is `-13968/pi` (`2R^4+32R^8+672R^10`, `G(1)=706`, `G'(1)=6984`, `z^1=-10476`). report already carries the erratum; report's statement that no report report inherited it missed report.
   - **The 4D U(1) "counterexample" of report is not an integrable gauge field.** `s_{12}=sin(2 pi (x_3+2x_4)/4)`, all other `s=0`, solves the divergence equation `sum_nu (s^+ - s^-)=0`, but a configuration with only `theta_{12}` nonzero must have `theta_{12}` independent of `x_3,x_4` by the Bianchi/curl identity. It refutes the displayed implication "stationarity alone forces `s_{mu nu}` independent of `x_mu,x_nu`", not report's conclusion; nonconstant 4D U(1) critical classification remains `OPEN`.
   - **Novelty/label flags.** The U(1) single-cube model with `V={0,3,6-2sqrt2,4,8,6+2sqrt2,9,12}` and Hessian determinant `3/16` in report duplicates report §1.3 and report §4.2 (independent confirmation, not a new model; 6-face exact partition formula agrees). report §3's "complex critical value exactly 2" is only `NUMERICAL`: with decimal `p,q`, `A(z)=2.000000000000 - 1.07e-14 i`, not an exact algebraic value; the structural branch-connectivity lesson stands, but the "PROVED exactly 2" label should be downgraded or exact algebraic `p,q` supplied.
6. **No new public-Wilson theorem is claimed.** The corrected maps and exact toy theorems sharpen the obstruction and quantifier ledger; they do not close legal-torus `a=2` membership or H2 cancellation.

---

## 1. Independent exact certification (`PROVED` algebra)

All checks are exact `Fraction` computations in `checks.py` (exit 0), using `z=1/beta` conventions of earlier working reports/report: `S_nu(z) = sum_k b_k^{(nu)} z^k`, `b_k^{(nu)} = ((nu+1/2)_k (1/2-nu)_k)/(k! 2^k)`, `B S_nu(t) = 2F1(nu+1/2, 1/2-nu; 1; t/2)`, `u=1-t/2`.

### 1.1 Hypergeometric singular coefficients and jet algebra

For zero-balanced `2F1`, `B S_nu = C_nu log u + D_nu u log u + ...` with
`C_nu = (-1)^{nu+1}/pi`, `D_nu = -(nu^2-1/4) C_nu = (1/4-nu^2) C_nu`.
Exact product/ratio rules for `C` and `E_u` (writing `C = c/pi`, `E = e/pi` with `c,e in Q`) were implemented as dual-number jets:
- `e_{fg} = f_0 e_g + g_0 e_f - 2 c_g f_1 - 2 c_f g_1`,
- `c_{f/g} = c_f - c_g`, `e_{f/g} = (e_f - (f_0/g_0)e_g + 2 c_g h_1 + 2 c_h g_1)/(g_0)`.
Exact verification (`checks.py` §A): `C_nu pi`, `D_nu pi` for `nu=0..8`; `T=S_0/S_1` jet `(T_1, C_T pi, E_u(T) pi) = (1/2, -2, 3)`; and for `R_{m/2}=S_{m+1}/S_1`, `m=1..12`, `C(R) pi = (-1)^m - 1` and `E_u(R) pi = 3` (`m` odd) or `-2m(m+2) = -8j(j+1)` (`m=2j` even). This reproduces earlier working reports/report exactly and gives a one-line reason why half-integer `E_u` is independent of `j`.

### 1.2 Exact Bessel basis and a normalized finite-combination no-go theorem

Bessel recurrence `I_{n-1}-I_{n+1} = (2n/beta)I_n` gives the formal identity
`S_{n+1} = S_{n-1} - 2n z S_n` (`n>=1`).
Inductively `S_n = a_n(z) S_0 + b_n(z) S_1` with `a_n,b_n in Q[z]`:
`S_0: (1,0)`, `S_1: (0,1)`, `S_{n+1}: a_{n+1}=a_{n-1}-2nz a_n`, `b_{n+1}=b_{n-1}-2nz b_n`.
Exact values: `a_2=1`, `a_3=-4z`, `a_4=1+24z^2`, `a_5=-12z-192z^3`, `a_6=1+144z^2+1920z^4`, ...; `deg a_n = n-2` for every `n>=2` with nonzero leading coefficient (`checks.py` verifies through `n=14`; leading coefficients `1,-4,24,-192,1920,...`). Exact series identity `R_j = b_n + a_n T`, `T=S_0/S_1`, verified through `N=18` for `n=2..9`.

**Proposition 1.1 (`PROVED`, finite normalized linear combos).** Let `j_1,...,j_r > 0` be distinct positive half-integers (`R_0=1` is only an additive constant) and `c_1,...,c_r in C` not all zero. Then `Phi(z) = sum_i c_i R_{j_i}(z)` has a `t=2` Borel branch (equivalently, `sum_i c_i R_{j_i}` is not analytic at `t=2` in the Borel plane). In particular no nonzero finite constant-coefficient linear combination of nonconstant `R_j` cancels the branch, at any finite order.

**Proof.** Put `n_i = 2j_i+1 >= 2`. `Phi = A(z)+B(z)T`, with `A=sum c_i b_{n_i}`, `B=sum c_i a_{n_i}` polynomials. Since the `a_n` for distinct `n>=2` have distinct degrees `n-2` and nonzero leading coefficients, `B` is not identically zero. `A(z)` is polynomial hence single-valued at `t=2`; `T` has `C_T=-2/pi != 0`, so `B(z)T` retains a nonzero `u^m log u` singularity at `t=2` where `m>=0` is the vanishing order of `B` at `z=0` (multiplication by `z^m` maps the logarithmic branch to `u^m log u` by repeated Borel integration). Thus `Phi` has a branch at `2`. ∎

**Remark 1.2 (`PROVED` exact example).** Because `z`-dependent coefficients are allowed to use the recurrence, rational combinations exist: `R_1 + 4z R_{1/2} = (S_3+4zS_2)/S_1 = 1`. This explains why `R_1` has zero leading log and lower-order branch `E_u=-16/pi`, while `R_{1/2}` has leading log `-2/pi`: multiplying by `z` integrates the Borel transform. Constant-coefficient combinations cannot exploit the recurrence; `z`-dependent ones can shift the branch to arbitrary finite order.

### 1.3 Exact coefficients for finite spin combinations and monodromy check

For a nonzero `B(z) = beta_m z^m + ...`, with `C_T = -2/pi`, the leading Borel singularity is
`D_m u^m log u`, `D_m = beta_m C_T (-2)^m/m!`.
For `B u^m log u`, coefficient transfer gives `k^m E_k -> D_m (-1)^{m+1} m!`, with `E_k = k 2^k [z^k]F(z)/k!`.
Exact evaluations (`checks.py` §A):
- `R_{1/2}-R_{3/2}`: `B(z)=-24z^2`; `D_2 pi = 96`; `k^2 E_k -> -192/pi = -61.115498` (original numerical `-61.1139`).
- `5R_{1/2}-6R_{3/2}+R_{5/2}`: `B(z)=1920z^4`, `A(z)=20z-480z^3-3840z^5`; `D_4 pi=-2560`; `k^4 E_k -> 61440/pi = 19556.959407` (original `~1.955e4`).
- Unnormalized `S_nu` monodromy: the Taylor matrix `[w^k] h_nu(w)` (`nu=1..5`, `k=0..4`) has nonzero determinant `132300`; the plain moment Vandermonde matrix `(nu^2)^k` has determinant `10973491200` (the number quoted in report; both certify the triangular Vandermonde argument that no nonzero finite linear combination of unnormalized `S_nu` cancels `t=2`).

---

## 2. Constrained worldsheet/spin-sum models audited

The solvable models are internally consistent but are **toys**, not 4D SU(2) Wilson results:
- **One-vertex `m`-gon `C_m` (`U_1...U_m=I`, report): `PROVED` toy.** `Z_m=sum_j d_j^2 a_j^m`; critical values `m - k cos theta` with `k=N_+-N_-`, constraint `(-1)^{N_-}M_+^k=I`; all complex critical values real; `2` never a critical value (Niven); for `m=2,3,4` nearest nonzero value `4`, disk `|t|<4` analytic; termwise spin asymptotics diverge at every finite `z^k` order because `[z^k]S_nu^m` grows as `nu^{2k}` (weighted `nu^{2k+2}`).
- **U(1) `N`-face closed constraint (`sum theta_i=0 mod 2pi`, earlier working reports/report): `PROVED` toy.** Exact critical values `V_N` formula; `2 notin V_N` for all `N>=2`; `N=6` gives `{0,3,6-2sqrt2,4,8,6+2sqrt2,9,12}`; nearest positive `3`, Hessian determinant `3/16` in 5 constraint coordinates, two-saddle prefactor `(8/sqrt3)(2pi)^{5/2} beta^{-5/2} e^{-3 beta}` agrees with exact partition sum. For `N>=10` nearest positive critical value drops below `2`, so removing `t=2` does not imply a larger Borel radius.
- **Two-holonomy U(1) constraint `theta_1+theta_2=alpha` (`PROVED` toy).** `A=2-2cos(alpha/2)cos(theta-alpha/2)`, `Z=e^{-2 beta}I_0(2cos(alpha/2)beta)`, nearest singularity `t=4|cos(alpha/2)|`; `alpha=2pi/3` reproduces `t=2`; `alpha=pi` is entire; `alpha>2pi/3` moves the singularity below `2`. Equality constraints are not generic Bianchi/parity constraints.
- **2D SU(2) torus full spin sum (report): `PROVED` for `P=1,2`, `NUMERICAL` for `P=3..6`.** Exact `Z_P=sum_{d>=1}[(2/beta)I_d]^P`, Euler-Maclaurin bulk plus endpoint `-1/2[(2/beta)I_0]^P`; endpoint `z`-Borel log coefficient `B_P = P 2^{P/2-1} pi^{-(P/2+1)} != 0`; bulk nearest singularities `>2` for `P<=6` (exact `P=2` via `I_0(2 beta)`). This is an exact full-spin non-cancellation counterexample in a 2D solvable gauge model, not 4D.

**Scope:** none of these models determines actual 4D legal-torus `a=2` membership; they show cancellation is algebraically possible under constraints (when all critical values avoid `2`), and that toy constraints can preserve, remove, or move singularities below `2`.

---

## 3. Complex saddles, connectivity, and legal-torus `a=2` membership

- **Finite critical value set (`PROVED`, earlier working reports).** `A_C` is regular on the smooth affine `X=(SL_2(C))^E`; its critical locus is affine algebraic with finitely many irreducible components, and `A_C` is constant on each. Hence finite critical values form a finite set; no continuum/cut of finite critical values. Membership `2 in V_crit(Lambda)` is the finite algebraic test; atypical values at infinity remain `OPEN` (toy `f=2+x+x^2 y` shows finiteness of critical values does not exclude atypical values in general affine geometry).
- **Real constant-link spectrum (`PROVED`, re-derived independently).** Frame partitions of `m<=4` active axes into orthogonal eigenspaces give exactly `{2,4,9/2,6,8,10,21/2,32/3}` (plus `0` flat); minimum positive `f=2`, so on `L^4`, `L>=8`, non-flat real constant-link action `>=2 L^4=8192`. The two-axis `alpha`-stationarity check confirms report's gap: `f=2 sin^2(0.2)=0.0789<2`, so full axis stationarity is needed for the proof.
- **Explicit action-2 saddles are non-legal (`PROVED`).** The 2D `L=2` single-`-I` saddle (`C=i sigma_1`, `D=i sigma_3`, commutator `-I`) lifts to action `2 L_3 L_4` (`2` on `(2,2,1,1)`, `8` on `(2,2,2,2)`, `128` on `(2,2,8,8)`); constant-link `2` on `(1,1,1,1)` lifts to `2L^4` (`8192` on `8^4`). Cube parity excludes single `-I` faces on legal tori; minimal `{0,pi}` cocycle action `12`; constant abelian flux `~19.74`; 2D U(1) classification has no `2/L^2` lift. No known legal-torus construction gives `A_C=2`.
- **Complex-saddle connectivity (`COUNTEREXAMPLE` toy; `NUMERICAL` only for the explicit polynomial).** The report degree-6 polynomial with decimal `p=1.921441218668364`, `q=5.528609239330051` has real critical values `0, 5.938471144, 6.835022724` and complex pair `p +/- i sqrt(q-p^2)` with `Re A(z)=2.000000000000`, `Im A(z)=-1.07e-14`; series around the global minimum decay (`n 2^n a_n/n!` at `n=24` `~2.46e-14`), consistent with real radius `~6.835` not `2`. The structural conclusion-complex critical value at real `2` on a disconnected inverse branch need not produce a physical positive-axis `t=2` branch; thimble/branch connectivity and nonzero Stokes projection are required-is a useful `COUNTEREXAMPLE` to any membership-implies-persistence claim. **Repair:** `A(z)=2` here is numerical, not exact, because `p,q` are decimals; either label `NUMERICAL` or supply algebraic `p,q` with exact `A(z)=2`.
- **report 4D U(1) gap refinement.** The displayed `s_{12}=sin(2 pi (x_3+2x_4)/4)` field is divergence-free but not curl-integrable (only-`theta_{12}` nonzero forces `theta_{12}` independent of `x_3,x_4`). It shows the PDE implication in report §2.4 was incomplete, but is not an actual U(1) critical configuration. Real nonconstant 4D U(1) and nonabelian complex critical points at `A=2` remain `OPEN`.

---

## 4. Sectorial / consumer quantifier repair (updated ledger)

- **Rate range `Q1` (`PROVED` correction).** B3 at a single `c_r` yields remainder rates `c in (c_*, c_r]`, not all `(c_*, c_1)`; `c_* = 3 pi^2/11 = 2.6917102912`, `s=log2/c_*=0.2575118068`; the dyadic `t0=2` excess factor at `k=40` is `2^{40(1-2/c_*)}=1242.577`. `e^{-2.7*10}/e^{-5*10}=e^23=9.745e9` shows why `c_r=2.7` gives no rate `5` bound. Repair: state `(c_*, c_r]` or assume B3 for every `c_r < c_1`.
- **Nonlinear singularities `Q2` (`PROVED` repair; original example `COUNTEREXAMPLE`/bug).** Finite-sum exclusion `2 notin sum_{j=1}^n s_j` is insufficient because infinite convolution/geometric series can accumulate at `2`. The example set `{1,-sqrt(2)}` in earlier working reports fails (`1+1=2` is itself a finite sum). Corrected counterexample set `{sqrt(2),-1}`: finite sums `m sqrt(2)-n` (`m,n>=0`) never equal `2` (if `m>=1`, `sqrt(2)` would be rational; `m=0` gives `n=-2`), while `m=408,n=575` gives `|m sqrt(2)-n-2|=8.666e-4` and convergents make `2` a limit point. Correct `(C2*)`: the analytically continued nonlinear Borel expression is analytic in a neighborhood of `t=2`; equivalently `2` is neither a finite convolution/pole/zero coincidence nor an accumulation point of its generated singularity set.
- **Zero-mode/log `Q3`/`(B0)` (`PROOF SKETCH WITH GAPS`).** Fixed-torus `log Z = -(9V-3)/2 log beta + log log beta + log c_Lambda + O(1/log beta)`; the pure integer-power Borel transform is undefined for full H2 forms until the zero-mode/log sector is separated. Any conditional sectorial theorem must include `(B0)` alongside `(B1)-(B4)`.
- **Provider vs consumer (`PROVED` quantifier mismatch; `OPEN` target).** Even granting `(B0)-(B4)`, the conditional Borel remainder theorem gives only the tuned weak-coupling tail `beta_k=s k`, `k>=k_0`, for one Wilson block map. The consumer `(H2)_diag` requires all `k>=12`, all `0<=beta_k<=k+2`, all even `L_{0,k}` in the exponential Cor-166 range, and every intermediate non-Wilson law `mu^{(j)}`; mismatches M1-M7 remain. At fixed bounded `beta_k=2`, `e^{-c_r*2}/2^{-k}->infinity` for any fixed `c_r`, so no exponential Borel rate can cover the full box; a restricted-tail consumer statement would be required.
- **Circularity/strength.** The conditional theorem is not logically circular, but `(B3)` and `(B4)` contain target-adjacent all-`f` uniform control and intermediate non-Wilson laws; it is a conditional packaging, not a closure of `(H2)`.

---

## 5. Stale constants and errata table

| Item | Old / printed | Corrected / verdict | Label |
|---|---|---|---|
| Area<=10 `G<=10` | `2R^4+32R^8+224R^10`, `G(1)=258`, `G'(1)=2504`, `C=-5008/pi`, `z^1=-3756`, jump `10016` | `2R^4+32R^8+672R^10`, `G(1)=706`, `G'(1)=6984`, `C=-13968/pi`, `z^1=-10476`, jump `27936` | `PROVED` arithmetic; stale `-5008/pi` still in report line 33 and older drafts; `ERRATA.md` covers public `BOREL_CANCELLATION.md` |
| Area 12/14 bulk | old `2,32,224` table superseded | `c_R=(2,32,672,616,22784)`; cumulative `-666704/pi`; `4^4` `-663132/pi`; + mixed16 `-688976/pi` bulk, `-685404/pi` `4^4`; all negative | `QUOTE` report + `PROVED` arithmetic |
| Q2 example | `{1,-sqrt(2)}` "no finite sum equals 2" | fails: `1+1=2`; use `{sqrt(2),-1}`; no finite sum=2, `2` an accumulation point | `ERROR` + `PROVED` repair |
| Double-well density | `rho=1/(2s)[...]`, `rho~1/sqrt(2-a)`, `B I~-2 sqrt(2-t)` | `rho=1/(4s)[...]`, `rho~1/(2 sqrt(2-a))`, `B I~-sqrt(2-t)`; quoted limit `1/(2 sqrt(pi))` and jump `sqrt(pi)` are consistent with `c=1/2` | `BUG` in display; downstream numbers stand |
| report complex toy | "`A(z)=2 exactly` (`6e-15`)" labelled PROVED | decimal `p,q` gives `A(z)=2-1.07e-14 i`; only `NUMERICAL` until algebraic exact values supplied | `NUMERICAL`; label repair |
| report 4D U(1) example | divergence-free `s` satisfies every link variation | not integrable (Bianchi violated); refutes displayed implication, not actual critical-point conclusion | `BUG` in counterexample scope |
| U(1) cube toy | presented as new in report | duplicates report §1.3 and report §4.2; independent confirmation | `PROVED` toy, novelty correction |

---

## 6. Status table

| Item | Result | Label |
|---|---|---|
| `C_{S_nu}, D_{S_nu}, C(R_j), E_u(R_j)` | exact values verified `nu=0..8`, `m=1..12`; basis identity `R_j=b_n+a_nT` | `PROVED` exact |
| Constant-coefficient finite linear combos of `R_j` | nonzero combination always has `t=2` branch; exact vanishing-order criterion | `PROVED` (new) |
| `R_{1/2}-R_{3/2}`, `5R_{1/2}-6R_{3/2}+R_{5/2}` limits | `-192/pi=-61.115498`, `61440/pi=19556.959407` | `PROVED` exact (replaces numerical) |
| Unnormalized finite `S_nu` monodromy | Vandermonde nonzero; actual coef det `132300`, moment det `10973491200` | `PROVED` |
| Higher-area/mixed arithmetic | all negative through area14/cost16; corrected `-13968/pi`, `-666704/pi`, `-688976/pi`, `-685404/pi` | `PROVED` arithmetic (counts `QUOTE` report) |
| Toy constrained models (`C_m`, U(1) N-face, two-holonomy, 2D SU(2) torus) | exact cancellation/non-cancellation statements; not 4D | `PROVED`/`NUMERICAL` toys only |
| Real constant-link spectrum | `{2,4,9/2,6,8,10,21/2,32/3}`, min positive `2`, legal `>=8192` | `PROVED` |
| Legal-torus `A_C=2` membership, atypical values at infinity, nonconstant 4D U(1) | neither existence nor exclusion; open | `OPEN`/`PROOF SKETCH WITH GAPS` |
| Complex-saddle connectivity | membership not sufficient; thimble/Stokes projection needed; decimal toy only | `COUNTEREXAMPLE` toy + `NUMERICAL` example; structural criterion `PROVED` logic |
| Quantifier repairs Q1/Q2*/Q3 and consumer mismatch | rate `(c_*,c_r]`; neighborhood analyticity; `(B0)` zero-mode separation; M1-M7 mismatch | `PROVED` corrections; conditional/open actual Wilson |
| Actual 4D SU(2) `t=2` cancellation/persistence | neither unconditional cancellation nor persistence proved | `OPEN` |

---

## 7. Files and reproduction

All files in `[redacted]/yang-mills/[internal archive]`:
- `REPORT.md` - this report.
- `checks.py` - pure-stdlib deterministic checks (sections A-F; exact `Fraction` jets/polynomials/series; numerical only for the double-well asymptote and decimal complex toy); `python3 checks.py` exits 0 in ~6 s.
- `checks_output.txt` - captured output.

**Limits/caveats.** Higher-area supports/amplitudes (`2,32,672,616,22784` etc.) are quoted from the corrected report enumeration and rechecked only arithmetically; no independent graph re-enumeration is performed here. The U(1) cube, two-holonomy, `C_m`, 2D SU(2) torus, and double-well/complex-polynomial models are toys/testbeds, never 4D SU(2) Wilson proofs. The complex-saddle connectivity polynomial uses decimal parameters and is `NUMERICAL`; the exact algebraic claim of `A=2` is not certified. No actual-Wilson cancellation, persistence, `(H2)`, or a breakthrough claim is made.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
