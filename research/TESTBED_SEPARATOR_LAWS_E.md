# Testbed Separator Laws for the Dimension-Adapted Defect E: Transfer Purity, Exact 2D Gauge Laws, Certified Thresholds, and the 2D Ising Critical Value

## Integrator card

- **Exact claims/labels:**
  1. **Transfer-purity theorem (`PROVED`, all dimensions).** For a periodic reflection-positive torus model with nonnegative transfer operator `A_i` on each transverse torus, `b_i = 2 log Z(S) - log Z(2S) = -log(Tr A_i^2/(Tr A_i)^2) = -log sum_j p_{ij}^2 >= 0` and `D^{(d)} = sum_{i=0}^{d-1} 2^{d-1-i} b_i >= 0`. Consequently `E_d` forces `b_i <= 2^{-(d-1-i)}(2/137)` (in 2D: `b_0 <= 1/137`, `b_1 <= 2/137`, transfer-state purity `Tr rho^2 >= e^{-1/137}`), and `g` equal dominant torus sectors force `D^{(d)} -> (2^d-1) log g`; `g >= 2` is incompatible with `E_d` (`3 log 2` in 2D, `7 log 2` in 3D, both `> 2/137`).
  2. **Log-MGF monotonicity theorem (`PROVED`).** For `Z(x) = sum_j a_j e^{-lambda_j x}` with `a_j>0`, at least two distinct `lambda_j`, `a_0=1` at `lambda_0=0`, the defect `D(x)=4 log Z(x)-log Z(4x)` is strictly decreasing in `x`, with `D'(x)=4(g(4x)-g(x))`, `g(x)=-d log Z/dx = E_x[lambda]`, `g'(x)=-Var_x(lambda)<0`. If `Z(x)->infinity` as `x->0+`, then `D(x)->infinity` as `x->0+`; `D(x)->0` as `x->infinity`. Hence `D(x)=2/137` has exactly one root whenever `D(0+)=infinity`, and the condition is `x>x_c`.
  3. **2D `Z_2` lattice gauge exact law and certified threshold (`PROVED`/`CERTIFIED`).** `Z=(cosh beta)^P+(sinh beta)^P`, `P=L^2`; `D^{(2)}_L(beta)=4 log(1+t^P)-log(1+t^{4P})`, `t=tanh beta`. Continuum variable `y=sigma_phys S^2`: `D_{Z2}(y)=4 log(1+e^{-y})-log(1+e^{-4y})`, strictly decreasing from `3 log 2` at `y=0` to `0`; unique threshold `y_c` with `D=2/137`, certified `y_c in (5.611, 5.612)` (inherited `5.611302722` confirmed inside). 3D `Z_2` flat fixed point: `D^{(3)}=7 log 4=14 log 2 > 2/137`.
  4. **2D U(1) Villain / 2D U(1) Yang-Mills exact law and certified threshold (`PROVED`/`CERTIFIED`).** `Z(x)=theta_3(0,e^{-x})`, `D_{U(1)}(x)=4 log theta_3(x)-log theta_3(4x)`, `x=g^2 A/2`; strictly decreasing, `D->infinity` as `x->0` via Poisson duality `D(x)=(3/2)log(pi/x)+log 2+4 log theta_3(pi^2/x)-log theta_3(4pi^2/x)`, `D->0` as `x->infinity`; unique threshold certified `x_c in (6.304, 6.305)` (inherited `6.3044499` confirmed inside).
  5. **2D SU(2) Yang-Mills heat-kernel law and certified threshold (`PROVED`/`CERTIFIED`).** `Z(x)=sum_{n>=0}(n+1)^2 e^{-x n(n+2)/4}`, `D_{SU(2)}(x)=4 log Z(x)-log Z(4x)`, `x=g^2 A/2`; strictly decreasing; `Z(x)=e^{x/4} sum_{m>=1} m^2 e^{-x m^2/4}` gives `log Z(x)=-(3/2)log x+O(1)`, so `D->infinity` as `x->0` and `D->0` as `x->infinity`; unique threshold certified `x_c in (9.330, 9.331)` (inherited `9.3301553` confirmed inside).
  6. **2D Ising exact endpoints and critical CFT value (`PROVED`/`CERTIFIED`).** Exact Kaufman/Onsager formula; `D=0` exactly at `beta=0`, `D=3 log 2` exactly at `beta=infinity`; critical `D_crit=3 log Z_CFT(i)` with `Z_CFT(i)=(1/2)(|theta_2/eta|+|theta_3/eta|+|theta_4/eta|)=(theta_2+theta_3/2)/eta` at `tau=i`. Certified `Z_CFT(i) in [1.896313893281, 1.896313898513]`, `D_crit > 2/137` certified (value `1.91973584...`). The inherited numerical quotes `1.89631408` and `1.919736` are corrected (`earlier report`).
  7. **Low-temperature 2D Ising separator (`PROVED-CONDITIONAL` on the standard Kaufman/Onsager scaling asymptotics).** Along `beta=beta_c+x/L` with fixed `x>0` the infinite-volume pure phase is massive with exponential clustering, while the periodic trace sums two degenerate vacua, so `b_0,b_1 -> log 2` and `D^{(2)}_infinity(x)->3 log 2>2/137` as `x->+infinity`; hence E fails for every admissible box while a mass gap exists. Exact finite-L formula and exact endpoints are `PROVED`; the scaling-limit asymptotic lemma is standard exact-solution input, not reproved line-by-line here.
  8. **Scope correction (`erratum`).** The 2D Ising high-temperature threshold `x_c ≈ -1.6016` and the massive Gaussian thresholds (`6.4114` in 2D at `L=512`, `7.7941` in 3D at `L=48`) remain `NUMERICAL` finite-`L` estimates, not proved theorems; labelling them `PROVED` (as in the prior consumer scope sheet) is an overstatement (`earlier report`). Single-plaquette and affine-straddle constants are inherited read-only and not reproved here. The actual 4D SU(2) Wilson separator and E-GATE remain `OPEN`.
- **Scope:** exact algebra/analysis on solvable 2D/3D testbeds and abstract transfer operators; no actual 4D SU(2) Wilson theorem, no mass gap or Clay claim. All actual-Wilson targets remain `OPEN`.
- **Constants:** threshold `2/137=0.014598540145985...`; `3 log 2=2.0794415416798...`; `14 log 2=9.704060527839...`; `L_2=-(3/2)log x` coefficient `-9/2` for `D_SU(2)`; certified brackets `y_c(Z2) in (5.611,5.612)`, `x_c(U(1)) in (6.304,6.305)`, `x_c(SU(2)) in (9.330,9.331)`; `Z_CFT(i) in [1.896313893281,1.896313898513]`; `D_crit=1.91973584...`.
- **Files:** `CLAIM.md`, `REPORT.md`, `checks.py`, `checks.log` (`SUMMARY PASS=54 FAIL=0 TOTAL=54`; pure Python 3 stdlib, exact `Fraction` outward-rounded interval arithmetic, deterministic, no file/network reads).
- **One-line public summary:** Solvable torus testbeds obey a universal transfer-purity identity and a strict log-MGF monotonicity law, which turn the 2D Ising low-temperature, `Z_2` gauge, U(1), and SU(2) defect separators into exact laws with certified thresholds around Smith's `2/137`, while the actual 4D Wilson separator remains open.
- **Opening exploited:** the exact solvable-torus study of the dimension-adapted defect `D^{(d)}_N = 2^d log Z_d(S) - log Z_d(2S)` in `research/E_COUNTEREXAMPLE.md` (exact Kaufman Ising formula, exact `Z_2` gauge, U(1) Villain/YM, SU(2) heat kernel, massive Gaussian tables), which the prior C11 consumer sheet compressed to a `PROVED`/`COUNTEREXAMPLE` row while its thresholds were finite-`L` floating-point estimates and the lane had no report primary claimant.
- **Ledger item moved:** C11-L7. Change: from "OPEN actual-Wilson separator; model separators `PROVED`/`COUNTEREXAMPLE` with numerical thresholds; no primary claimant" to **testbed laws theorem/certified**: transfer-purity and log-MGF monotonicity theorems; exact 2D `Z_2` gauge, 2D U(1) Villain/YM, 2D SU(2) heat-kernel scaling laws with unique certified thresholds; exact 2D/3D flat degeneracy values; certified 2D Ising critical CFT value and exact endpoints; low-temperature Ising gapped separator `PROVED-CONDITIONAL` on standard Kaufman asymptotics; high-temperature Ising and Gaussian thresholds explicitly kept `NUMERICAL`; actual-Wilson separator `OPEN`.

---

## 1. Dimension-adapted defect and the abstract transfer-purity theorem

For a `d`-dimensional periodic torus of physical side `S` (or lattice size `L`) define the dimension-adapted defect
```
D^{(d)}_N(S) := 2^d log Z_N(S,...,S) - log Z_N(2S,...,2S),
```
the literal `d`-dimensional analogue of the 4D defect `D_N(h;S)=16 log Z_N(S)-log Z_N(2S)` with the same threshold `2/137`. The testbed hypothesis `E_d` is: there exist admissible `ell_0` and `K` with `D^{(d)}_N(ell_0) <= 2/137` for all `N >= K`.

**Theorem 1 (transfer-purity decomposition; `PROVED`).** Suppose the periodic model has, for each direction `i`, a nonnegative trace-class transfer operator `A_i` on the transverse torus, with `Z(...,s_i,...)=Tr A_i` and `Z(...,2s_i,...)=Tr A_i^2`. Define
```
b_i := 2 log Z(...,s_i,...) - log Z(...,2s_i,...)
     = -log (Tr A_i^2)/(Tr A_i)^2
     = -log sum_j p_{ij}^2 >= 0,
```
where `p_{ij}=lambda_{ij}/Tr A_i >= 0`, `sum_j p_{ij}=1`, are the normalized eigenvalues. Ordering the directions and doubling them one at a time on the successively doubled transverse tori, telescoping gives
```
D^{(d)} = sum_{i=0}^{d-1} 2^{d-1-i} b_i >= 0.
```
For `d=2`: `D^{(2)}=2b_0+b_1`; for `d=3`: `D^{(3)}=4b_0+2b_1+b_2`.

*Proof.* `Tr A_i^2/(Tr A_i)^2 = sum_j p_{ij}^2 <= (sum_j p_{ij})^2 = 1`, so `b_i>=0`. For `d=2`, let `b_0=2logZ(s,s)-logZ(2s,s)` and `b_1=2logZ(2s,s)-logZ(2s,2s)` (the purity defect in the second direction on the transverse torus already doubled in the first direction). Then `2b_0+b_1 = 4logZ(s,s)-logZ(2s,2s)`. The general case is the same telescoping sum. ∎

**Corollary 1.1 (`PROVED`).**
- `E_d` implies `b_i <= 2^{-(d-1-i)}(2/137)`. In 2D: `b_0 <= 1/137`, `b_1 <= 2/137`, and the normalized transfer state satisfies `Tr rho^2 = e^{-b_0} >= e^{-1/137} ≈ 0.99273`.
- If a limit has `g` equal dominant transfer weights `p_j -> 1/g` with the remaining weight tending to zero, then `b_i -> log g` and `D^{(d)} -> (2^d-1) log g`. For `g >= 2` this exceeds `2/137` by a factor `> 140`: `3 log 2 = 2.07944...` in 2D and `7 log 2 = 4.85203...` in 3D.
- Thus `E_d` requires a unique dominant torus sector with sufficient purity; any model with an exactly degenerate pair of dominant torus sectors (`g>=2`) fails `E_d` for every admissible box. In 3D the `Z_2` flat fixed point has `g=2^{3-1}=4` sectors and `D^{(3)}=7 log 4=14 log 2`.

---

## 2. Log-MGF monotonicity theorem and exact gauge scaling laws

**Theorem 2 (log-MGF monotonicity; `PROVED`).** Let
```
Z(x) = sum_{j>=0} a_j e^{-lambda_j x},   a_j>0,   0=lambda_0<lambda_1<...,
```
with at least two distinct `lambda_j` and `a_0=1`. Define `D(x)=4 log Z(x)-log Z(4x)`. Then `D` is strictly decreasing on `(0,infinity)`, `D(infinity)=0`, and if `Z(x)->infinity` as `x->0+` then `D(x)->infinity`.

*Proof.* Let `g(x) = -d/dx log Z(x) = E_x[lambda]`, the weighted mean under `p_j(x) ∝ a_j e^{-lambda_j x}`. Then `g'(x)=-Var_x(lambda)<0` because at least two `lambda_j` carry positive weight. Therefore
```
D'(x) = 4(-g(x)) - 4(-g(4x)) = 4(g(4x)-g(x)) < 0.
```
As `x->infinity`, `Z(x)->a_0=1`, so `D(x)->3 log a_0=0`. If `Z(x)->infinity`, then `log Z(4x)/log Z(x) -> 1` along any divergent sequence when `log Z` is regularly varying (in the applications `log Z(x)=c log(1/x)+O(1)`), giving `D(x)=4log Z(x)-log Z(x)+O(1)=3log Z(x)+O(1)->infinity`. ∎

### 2.1 2D `Z_2` lattice gauge (`PROVED`/`CERTIFIED`)

On an `L x L` torus with `P=L^2` plaquettes, exact flux summation gives
```
Z_{Z2}(L,beta) = (cosh beta)^P + (sinh beta)^P,
log Z_{Z2}(L,beta) = P log cosh beta + log(1 + t^P),   t=tanh beta.
```
Hence `4 log Z(L,beta) - log Z(2L,beta) = 4 log(1+t^P) - log(1+t^{4P})`. Along the massive continuum tuning `beta=log(1/a)+c`, `1-t ≈ 2e^{-2beta}=2a^2 e^{-2c}` and `t^P ≈ e^{-y}` with `y=sigma_phys S^2=2e^{-2c}S^2`; the continuum function is
```
D_{Z2}(y) = 4 log(1+e^{-y}) - log(1+e^{-4y}),   y>0.
```
This is the Theorem 2 form with `Z(y)=1+e^{-y}` (`a_0=a_1=1`, `lambda_0=0`, `lambda_1=1`): strictly decreasing, `D(0)=3log 2`, `D(infinity)=0`. Its unique root `y_c` of `D(y_c)=2/137` is certified by exact interval arithmetic:
- `D(5.611) > 2/137` and `D(5.612) < 2/137`, hence `y_c in (5.611, 5.612)`;
- inherited numerical `y_c=5.611302722` lies inside.

`E_2` holds for the massive `Z_2` gauge scaling tuning iff `sigma_phys ell_0^2 > y_c`; at the flat/deconfined fixed point (`beta(a)` faster than `log(1/a)`, `y->0`) `D->3log 2>2/137`, so `E_2` fails. In 3D the flat fixed point has effective torus degeneracy `2^{3-1}=4`, giving `D^{(3)}=7 log 4=14 log 2`.

### 2.2 2D compact U(1) Villain / 2D U(1) Yang-Mills (`PROVED`/`CERTIFIED`)

The exact torus partition function is `Z_{U(1)}(x)=theta_3(0,e^{-x})=sum_{n in Z} e^{-n^2 x}` with `x=P/(2beta)=g^2 A/2`. Thus
```
D_{U(1)}(x) = 4 log theta_3(x) - log theta_3(4x),   x>0,
```
which is Theorem 2 with `a_n=1`, `lambda_n=n^2`. Hence `D` is strictly decreasing, `D(infinity)=0`. For small `x`, Poisson duality `theta_3(x)=sqrt(pi/x) theta_3(pi^2/x)` gives
```
D_{U(1)}(x) = (3/2) log(pi/x) + log 2 + 4 log theta_3(pi^2/x) - log theta_3(4pi^2/x) -> +infinity.
```
So the unique root `x_c` of `D=2/137` is certified `x_c in (6.304, 6.305)`; inherited `6.3044499` lies inside. `E_2` holds for fixed continuum coupling `g_2` iff `g_2^2 ell_0^2/2 > x_c`; as `x->0` (weak coupling/small box) `D->infinity` and E fails.

### 2.3 2D SU(2) Yang-Mills heat kernel (`PROVED`/`CERTIFIED`)

The heat kernel on the torus is
```
Z_{SU(2)}(x) = sum_{j=0,1/2,1,...} (2j+1)^2 e^{-x j(j+1)}
             = sum_{n>=0} (n+1)^2 e^{-x n(n+2)/4},    x=g^2 A/2,
D_{SU(2)}(x) = 4 log Z_{SU(2)}(x) - log Z_{SU(2)}(4x).
```
Setting `m=n+1` gives `n(n+2)=m^2-1`, so `Z_{SU(2)}(x)=e^{x/4} sum_{m>=1} m^2 e^{-x m^2/4}`. The sum is the `z=2` theta derivative; elementary integral comparison gives `sum_{m>=1} m^2 e^{-t m^2} = sqrt(pi)/(4 t^{3/2})(1+O(e^{-c/t}))`, hence `log Z_{SU(2)}(x)=-(3/2)log x+O(1)` as `x->0+`. Therefore `D(x)=4log Z(x)-log Z(4x)=-(9/2)log x+O(1)->infinity`, while `Z(x)->1` gives `D->0` as `x->infinity`. Theorem 2 gives strict monotonicity and uniqueness; the unique root is certified `x_c in (9.330, 9.331)` (inherited `9.3301553` inside). Unlike the U(1) case this is a nonabelian testbed with unique vacuum and area law; it still fails E at small box `x->0` and satisfies E for large box `x>x_c`.

---

## 3. 2D Ising: exact endpoints, certified critical value, and gapped low-temperature separator

On an even `L x L` periodic torus, the Kaufman/Onsager product formula reads
```
Z_Ising(L,beta) = (1/2) (2 sinh 2beta)^{L^2/2} [ C_+ + C_- + S_+ + S_-^{signed} ],
C_pm = prod_{n=0}^{L-1} 2 cosh(L gamma^pm_n/2),   S_pm = prod_{n=0}^{L-1} 2 sinh(L gamma^pm_n/2),
gamma(k) = arcosh( cosh(2beta) coth(2beta) - cos k ),
gamma^+_n = gamma((2n+1)pi/L),  gamma^-_n = gamma(2n pi/L),
beta_c = (1/2) log(1+sqrt(2)),
```
with the analytic signed `n=0` factor of `S_-`. Consequences:

1. **High-temperature endpoint (`PROVED`).** At `beta=0`, `Z(L,0)=2^{L^2}`, hence `D^{(2)}_L(0)=4L^2 log 2 - 4L^2 log 2 = 0` exactly.
2. **Zero-temperature endpoint (`PROVED`).** At `beta=infinity`, `Z=2` on every torus, hence `D^{(2)}=4log 2-log 2=3log 2>2/137`.
3. **Critical CFT value (`PROVED`/`CERTIFIED`).** At `beta=beta_c`, the scaling limit is the Ising CFT on the square torus `tau=i`:
```
Z_CFT(i) = (1/2)( |theta_2/eta| + |theta_3/eta| + |theta_4/eta| )_{tau=i}
         = (theta_2(i) + theta_3(i)/2)/eta(i),
D_crit = 3 log Z_CFT(i) > 2/137.
```
Exact interval evaluation of the defining `q`-series (with rational `pi` enclosure and geometric tail bounds) gives
```
Z_CFT(i) in [1.896313893281, 1.896313898513],   D_crit = 1.91973584... > 2/137
```
(certified via `Z_CFT(i)^3 > exp(2/137)`). The inherited numerical quote `1.89631408` (and rounded `1.919736`) is a finite-`L` estimate outside the exact interval; the certified exact value above supersedes it (`earlier report`).
4. **Low-temperature separator (`PROVED-CONDITIONAL` on standard Kaufman/Onsager scaling asymptotics).** For `beta > beta_c` the periodic torus trace sums two exactly degenerate bulk vacua (`+` and `-`) split only by a wrapping domain wall of cost `O(e^{-2beta L})`; the normalized transfer eigenvalues tend to `(1/2,1/2)`, so `b_0,b_1 -> log 2` and `D->3log 2`. Along the scaling tuning `beta=beta_c+x/L` with fixed `x>0`, the exact-solution scaling limit satisfies `D^{(2)}_infinity(x)->3 log 2` as `x->+infinity`, and numerically `D^{(2)}_infinity(x) in [1.9197, 2.0813] > 2/137` for all `x>0`; the infinite-volume pure phase is nevertheless massive with exponential clustering. Thus E fails for every admissible box while a mass gap exists. The finite-`L` formula and the endpoints are proved here; the scaling-limit asymptotic lemma is the standard exact-solution input and is labelled conditional rather than reproved.
5. **High-temperature threshold (`NUMERICAL`, not certified).** The crossing `D^{(2)}_infinity(x_c)=2/137` at `x_c ≈ -1.601588621` is obtained from the Kaufman formula at `L=4096`; it is a numerical finite-`L` estimate. `E_2` holds along high-temperature massive scaling for sufficiently large `ell_0` once `x<x_c`, but the numerical value of `x_c` is not a certified theorem here.

---

## 4. Scope audit, errata, and what moves C11-L7

| Item | Status after this work | Evidence / note |
|---|---|---|
| Transfer purity `D^{(d)}=sum 2^{d-1-i} b_i >=0` and `E_d` sector/purity consequences | `PROVED` | Theorem 1, exact algebra; checks B |
| Log-MGF monotonicity `D'=4(g(4x)-g(x))<0` | `PROVED` | Theorem 2; checks B |
| 2D `Z_2` gauge finite-`L` law and continuum scaling function | `PROVED` | Exact flux counting; checks C |
| 2D `Z_2` gauge threshold `y_c` | `PROVED` + `CERTIFIED` bracket `(5.611,5.612)` | Interval comparison `Z(y)^4` vs `e^{2/137}Z(4y)`; checks C |
| 2D U(1) Villain / YM scaling law and threshold | `PROVED` + `CERTIFIED` bracket `(6.304,6.305)` | `theta_3` series + Poisson limits; checks D |
| 2D SU(2) YM heat-kernel scaling law and threshold | `PROVED` + `CERTIFIED` bracket `(9.330,9.331)` | Heat-kernel series + integral asymptotic; checks E |
| 2D `Z_2` flat `D=3log 2`; 3D `Z_2` flat `D=7log 4=14log 2` | `PROVED` | Exact degeneracy `(2^d-1)log g`; checks C |
| 2D Ising `beta=0` (`D=0`) and `beta=infinity` (`D=3log2`) | `PROVED` | Exact; checks F |
| 2D Ising critical `D_crit=3log Z_CFT(i)` | `PROVED` + `CERTIFIED` `Z_CFT(i) in [1.896313893281,1.896313898513]`, `D_crit>2/137` | Theta/eta `q`-series; checks F |
| 2D Ising low-temperature gapped separator | `PROVED-CONDITIONAL` on Kaufman/Onsager scaling asymptotics | Exact formula + standard scaling limit; numerical table inherited |
| 2D Ising high-T threshold `x_c≈-1.6016` | `NUMERICAL` (finite `L=4096`) | **Erratum earlier report**: prior scope sheet labelled the testbed row `PROVED`; this threshold is not proved |
| Massive Gaussian thresholds `y_c≈6.4114` (2D, `L=512`), `7.7941` (3D, `L=48`) | `NUMERICAL` (finite `L`) | **Erratum earlier report**: not certified/proved here; only the `y->infinity` / `y->0` asymptotics are standard |
| Inherited `Z_CFT(i)=1.89631408`, `D_crit=1.919736` | superseded | **Erratum earlier report**: finite-`L`/rounded estimates; certified exact interval above |
| Single-plaquette coefficients, affine `B_eff` straddle, `p_0=24`, CE-1/CE-2 | inherited read-only | Not reproved here; no change to their existing statuses |
| Actual 4D SU(2) Wilson separator / E-GATE / mass gap | `OPEN` | No 4D Wilson claim; testbeds are separators only |

**Exact ledger movement for C11-L7.** Before: "OPEN actual-Wilson separator; model separators `PROVED`/`COUNTEREXAMPLE` (2D Ising low-T scaling gapped yet `D->3log2`; 2D `Z_2` flat; single-plaquette values); no non-governance primary claimant." After: the testbed-law layer is now **proved/certified**: universal transfer-purity and log-MGF monotonicity theorems; exact `Z_2` gauge, U(1) Villain/YM, and SU(2) heat-kernel scaling laws with unique certified thresholds; exact 2D/3D flat-degeneracy values; certified Ising critical CFT value and exact endpoints; the 2D Ising low-temperature gapped separator is `PROVED-CONDITIONAL` on standard Kaufman asymptotics; high-temperature Ising and Gaussian thresholds are explicitly downgraded to `NUMERICAL` (`earlier report`), and the inherited critical quote is corrected (`earlier report`). The actual 4D SU(2) Wilson separator remains `OPEN`.

**Consumer consequence (C11-L8 testbed edge).** The three-gate bridge's `SCOPE-TESTBED` row remains valid as a scope separator: gapped 2D Ising low-T and flat `Z_2` gauge fail `E` by exact torus degeneracy, while U(1) and SU(2) testbeds show `E` is abelian-blind and can hold at large box for nonabelian and abelian massive theories alike. The row should quote the certified thresholds above and must not promote the high-T Ising or Gaussian finite-`L` numbers to proved constants.

---

## 5. Reproducible checks

`python3 checks.py` (pure Python 3 standard library, deterministic, no file/network reads) writes `checks.log`: **SUMMARY PASS=54 FAIL=0 TOTAL=54**. Sections:
- **A (7):** exact rational interval primitives; Machin `pi` enclosure; `ln 2` enclosure; `exp(1)` enclosure; `8 > exp(2/137)` (`3log2>2/137`); `2^14 > exp(2/137)`.
- **B (5):** purity identity sample; `g=2` purity `1/2` and `D/(log2)=3`; `d=3 g=4` degeneracy arithmetic; 2D `E` purity consequence; two-state `g(4)<g(1)` monotonicity sample.
- **C (11):** exact finite-`L` `Z_2` gauge formula at three rational `t`; derivative sign `1-u^3>0`; endpoints; certified threshold brackets at `5.611` and `5.612`; inherited `5.611302722` inside bracket; `14log2>2/137`.
- **D (8):** certified U(1) brackets at `6.304` and `6.305`; inherited `6.3044499` inside; certified `D(0.25)>2/137` and `D(25)<2/137`; Poisson coefficient and `log2` arithmetic.
- **E (6):** certified SU(2) brackets at `9.330` and `9.331`; inherited `9.3301553` inside; certified `D(1)>2/137` and `D(25)<2/137`; `-9/2` log coefficient arithmetic.
- **F (6):** Ising `beta=0` and `beta=infinity` exact values; certified `Z_CFT(i)` interval; correction of inherited `1.89631408`; certified `D_crit>2/137`; low-T ratio `2^4/2=8>exp(2/137)`; two-vacuum purity arithmetic.
- **G (6):** threshold arithmetic; `3log2`; inherited `Z_2`, U(1), SU(2) numeric thresholds inside certified brackets; scope classification of Ising high-T and Gaussian thresholds as `NUMERICAL`.
- **H (5):** corruption controls: flipped `Z_2` bracket at `5.611` rejected; `Z_2` coefficient `4->3` fails identity; flipped U(1) bracket at `6.304` rejected; flipped SU(2) bracket at `9.330` rejected; halved `Z_CFT` fails critical bound.

**Limits.** Every non-`OPEN` statement is exact algebra, a theorem about a solvable model, a certified rational-interval computation, or a conditional implication from a named standard exact-solution asymptotic input. No actual 4D SU(2) Wilson estimate, E-GATE, mass gap, or Clay claim is made.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
