# report - R1 Red-Team: Opening 32 (R10 weighted `(I1')_varpi`)

**Slot:** report (R1 Red-Team) · **Date:** 2026-12-23
**Inputs audited:** `research/report.md` (primary construction), `research/report.md`, `research/report.md`, `research/report.md`, `research/report.md` §R10, `the public repository/research/I1_I2_WEIGHTS.md` (read-only), Smith TeX `the working archive`, `sec07.tex` at the quoted locators, and `the working archive` (external survey lead only).

**Labels:** `QUOTE`; `PROVED` (complete elementary/arithmetic argument checked here); `PROVED-CONDITIONAL` (named unproved inputs); `PROOF SKETCH WITH GAPS`; `NUMERICAL` (finite/float check only); `COUNTEREXAMPLE` (explicit finite/algebraic model refuting a stated implication; not actual 4D SU(2) Wilson unless stated); `OPEN`.
**Reproducibility:** `python3 the working archive > the working archive 2>&1` - pure Python stdlib, exact `Fraction` arithmetic except explicitly marked float checks, **4145 PASS / 0 FAIL** (`checks.log`).

---

## 0. R1 verdict

The main mathematical architecture of report survives adversarial audit **conditional on its named open inputs**, but report and the public copy `I1_I2_WEIGHTS.md` contain **three repairable defects and one hidden uniformity obstruction** that were not recorded there:

1. **`Q` range error in Theorem 3.1 (`PROVED`, counterexample).** report claims `Raw(d_C,w)=a^{-sigma}Q` with `Q in [1, 1/(1-L^{-|d_C-w|})]` (or `N` at critical). This is **false for every `d_C>w`**: there `Q=(1-a^p)/(L^p-1)` with `p=d_C-w`, so `L^{-p} <= Q < 1/(L^p-1) <= 1/(L-1) <= 1/2` (for `L>=3`). Explicit smallest counterexample: `L=3, N=1, w=7, d_C=8` gives `Raw=a=1/3`, `sigma=0`, `Q=1/3<1` (not `>=1`). The closed-form sums and the exponent `sigma(d_C,w)=7-min(d_C,w)` are still correct; only the stated `Q` lower bound/range is wrong. Corrected range in Theorem A below.
2. **`d_C=0` channel omitted; "exactly `{4,5}`" is false as stated (`PROVED` algebra; OPEN for Wilson connectedness).** Smith `s05:lem:low` (`sec05.tex:72-80`) gives `sFiveV_0=R`, `sFiveV_1=sFiveV_2=sFiveV_3=0`, `sFiveV_4` nonconstant (dim 21). report's Table/Theorem 3.2 state the set of channels with `sigma>=2` is **exactly `{4,5}`** and never list `d_C=0`. At `d_C=0`, `sigma(0,w)=7-min(0,w)=7` for all `w>=0`; for `w=7`, `Raw ~ a^{-7}` and lattice total `~ beta_N a^{-5}` (`beta_N a^{w-5} a^{-w}=beta_N a^{-5}`), more singular than `d_C=4`. report §1.4 already noted this; report P1 and the public report did not propagate it into the table/theorem. The **minimal downward-closed subtraction set remains `{d_C<=5}`** (since it includes `d_C=0,1,2,3`), but the nonzero set with `sigma>=2` for `w>=6` is `{0,4,5}`, and the exact subtraction must include removal/connectedness vanishing of the `d_C=0` identity channel, which is an extra open Wilson input beyond "low parts `K_j` for `d_C=4,5`".
3. **Sharp total-mass budget and uniformity failure for product history weights (`PROVED` finite; `COUNTEREXAMPLE` finite; actual Wilson `OPEN`).** For any `(C,j)`-admissible weight on a finite filtration (report Theorem 2.2), not only `w(A)<=C nu(A)` but the global sum satisfies
   ```
   C_opt(w) >= sum_{A in Atoms(F_j)} w(A) = sum_{Z in Atoms(H)} (#F_j-atoms in Z) w_Z,
   ```
   with equality for `H=F_j` iff `w=c w_*`. Thus a weight `w_geo=prod_i varpi(g_i)` (`varpi<=1`) cannot satisfy the density floor `w_geo <= C w_*` with `C` uniform in depth whenever `sum_A w_geo(A)` is unbounded. Explicit finite counterexample to any automatic product-weight uniformity: on the depth-`d` binary tree with weight factor `q in (0,1)` per large-field step, `sum w_geo=(1+q)^d` and for equal atoms `C_opt=2^d` (attained at the all-small atom), so `C_opt -> infinity` for every fixed `q>0`, even though `w_geo<=1` and decays exponentially along high-large-field atoms. Hence report Cor. 2.7's `iff` is formally true finite-state, but the RHS density floor is not merely unproved for a literal Smith history weight: it requires the extra **summability budget `sum_A w_geo(A) <= C`** (or a renormalisation/restriction to the bad stratum with adaptive constant). Without it, the literal "uniform-`C` `(I1')_varpi` with prescribed `w_geo`" is refuted in the finite abstraction. No actual-Wilson counterexample is claimed; actual Wilson `(I1')_varpi`, `(I1)` remain `OPEN`.
4. **Likelihood-martingale constant is not uniform across refinement (`PROVED` finite).** report Prop. 2.6's `Z_j=dnu_j/dmu_j` is a `mu`-martingale admissible with constant `1/delta_min`, `delta_min=min_A mu(A)`. Sharpness: on `K` cells, `C_opt(Z_j)=1/min_A mu(A) >= K`, with equality for uniform `mu`, independent of `nu`; for any full-support `nu` and uniform `mu`, `Z_j(A)=K nu_j(A)` and `C_opt(Z_j)=K` exactly. This confirms report's qualitative "continuum `delta_min ->0`" caveat quantitatively: the finite likelihood martingale cannot give a refinement-uniform admissible constant.
5. **Consumer tolerance window and stale `eta=1` wording (`PROVED` algebra; `NUMERICAL` constants check).** The public report `I1_I2_WEIGHTS.md:142` says `sigma=1 => gamma=2 (eta=1), comfortably inside the sufficient range`; report Theorem 4.1 already corrected this: Smith's `(FT1)` requires some `eta in (0,1)` (`sec07.tex:1988`), so `eta=1` is the boundary. We prove the quantitative window theorem: for **every `kappa>1`** and every `eta in (0, 1-1/kappa]`, under the post-`d_C<=5` OPE, the `d_C=6` per-step ratio satisfies
   ```
   b_j / (s_j^{1+eta} ||I_j||_j) <= C_{eta,P} a^{(1-eta)/2},   C_{eta,P} <= 2^P (P/(e delta))^P, delta=(1-eta)/2,
   ```
   and the I-sum is `<= C beta_N a^eta (1-a^{1-eta})/(1-L^{eta-1}) ->0` with a constant that grows like `((1-eta)^{-P} * (1-L^{eta-1})^{-1})` as `eta ->1`. At the endpoint `eta=1` (or `kappa -> infinity`) the per-step bound still holds by a log, but the I-sum is `~ beta_N a N = beta_N a log(1/a)/log L`; the log loss is real and constants are not uniform in `kappa`. Thus any fixed window `(0,1-1/kappa]` works, `(0,1)` works non-uniformly, and `eta=1` is correctly excluded from `(FT1)`.
6. **Log-loss comparison wording clarified (`PROVED` algebra).** For `L>=3, N>=1, a=L^{-N}`: consistent `w=6,d_C=6` lattice total is `beta_N a N`, while `w=7,d_C=6` total is `beta_N a L(1-a)/(L-1)`; their ratio is `L(1-a)/((L-1)N) ~ L/((L-1)N)`, so `w=7` gains the factor `1/N` (removes the log). The double-count `beta_N a sum_j s_j^{-1} = beta_N L(1-a)/(L-1)=O(beta_N)` (wrong `sigma=2`) differs from the consistent `w=6` total by `L(1-a)/((L-1)aN)`, not merely by `N`. report's "the two differ by a factor `N`" is true only for consistent `w=6` vs `w=7`, not for the double-count vs consistent `w=6`; all final exponent conclusions are unchanged.

**Surviving core (verified/replicated, `PROVED` finite/abstract or `PROVED-CONDITIONAL`):** Theorem 2.2 exact admissibility duality, Theorem 2.3 canonical sequential atom-mass weight `w_*=nu(A_j)=prod p_i` with constant `1` (and strict supermartingale `E[m_j|F_{j+1}]<=m_{j+1}` per report), Corollary 2.4 one-step refinement defeat, Theorem 2.5 non-atomic positive-weight no-go, closed channel sums and `sigma(d_C,w)=7-min(d_C,w)` (extended to `d_C=0`), minimal subtraction `{d_C<=5}`, `w>=6` threshold, `w=5` critical `sigma=2`, suppression thresholds `theta>1` (`d_C=4`) and `theta>0` (`d_C=5`), first-order `L^{j+1-N}` log-free sum, `eta`-transfer for all `eta in (0,1)`, and the conditional `(I2)`/Ward/F3/scalar `E1`/Wightman chain on the three open inputs `(H-I1-ext),(H-OPE-ext),(H-SUB)`. Actual Wilson `(I1)`, `(I2)`, `E`, mass gap remain **OPEN**.

---

## 1. Details and repaired statements

### 1.1 Theorem A (corrected exact channel sum and `Q` ranges) - `PROVED`

Setup as report §3.1: `s_j=aL^j`, `j=0,...,N-1`, `a=L^{-N}`, odd `L>=3`. For residual `R_nu=a^w W_w`, the post-Ward raw pairing (logs suppressed) is
```
Raw(d_C,w;L,N) = a^{w-7} sum_{j=0}^{N-1} s_j^{d_C-w},   sigma(d_C,w):=7-min(d_C,w).
```
Exact closed forms (all exact `Fraction` checked for `L in {3,5,7}`, `N=1..8`, `w=4..9`, `d_C=4..10`, plus `d_C=0`):
```
d_C < w:  S = a^{d_C-w} (1-a^{w-d_C})/(1-L^{d_C-w}),  Raw=a^{d_C-7}(1-a^{w-d_C})/(1-L^{d_C-w}),
          Q = (1-a^{|p|})/(1-L^{-|p|}) in [1, 1/(1-L^{-|p|})),   |p|=w-d_C.
d_C = w:  S = N,  Raw = a^{w-7} N (with logs: <= L^P N^{P+1}),  Q=N.
d_C > w:  S = (1-a^{d_C-w})/(L^{d_C-w}-1),  Raw=a^{w-7}(1-a^{p})/(L^p-1), p=d_C-w,
          Q = (1-a^p)/(L^p-1) in [L^{-p}, 1/(L^p-1)) subset [L^{-p},1/2]  (L>=3).
d_C = 0:  Raw = a^{-7}(1-a^w)/(1-L^{-w}),  sigma=7,  Q in [1, 1/(1-L^{-w})).
```
Proofs: geometric sum; `Raw=a^{-sigma}Q` by direct substitution; `a=L^{-N}` makes the ranges exact: for `d_C<w`, `Q` increases from `1` at `N=1` to `<1/(1-L^{-|p|})`; for `d_C>w`, `Q` increases from `L^{-p}` at `N=1` to `1/(L^p-1)` and is `<1/2`. `checks.py` §D1-D9 also counts all `504` `d_C>w` cases and finds `Q<1` in every one (and `<1/2`), refuting the printed `Q>=1` claim. The `sigma` formula is unaffected and all asymptotic claims `Raw=a^{-sigma} times bounded factor` remain valid.

### 1.2 `d_C=0` and corrected minimal-subtraction ledger - `PROVED` algebra; `OPEN` Wilson connectedness

Allowed grades from Smith `s05:lem:low` (`sec05.tex:72-80`): `d_C in {0} union {4,5,6,...}`; grades `1,2,3` are zero. From Theorem A, `sigma(0,w)=7` for all `w>=0`. Consequences:
- For `w>=6`, the channels with `sigma>=2` are `{0,4,5}`, **not** `{4,5}`. Leaving `d_C=0` gives `sigma=7` (raw `a^{-7}`, lattice `beta_N a^{-5}` for `w=7`), more divergent than leaving `d_C=4` (`sigma=3`, raw `a^{-3}`).
- Downward-closed subtraction sets: `{d_C<=5}` is still the unique minimal downward-closed set giving `sigma<2` for all remaining channels; subtracting `d_C<=6` also gives `sigma=0` for `w>=7`; `w=5` remains `sigma=2` (critical) for any finite subtraction.
- Exact coincident subtraction must therefore include the `d_C=0` constant/identity channel. For the connected pairing `Cov(F_pi, ...)` the identity (vacuum expectation) channel is expected to be removed by centering/connectedness, but that vanishing must be proved (or assumed as part of `(H-SUB)`); it is not a consequence of subtracting only `d_C=4,5` low parts `K_j`. This matches report P1's "including `d_C=0` connectedness vanishing" and is recorded as `OPEN` for actual Wilson. `checks.py` §D16-D22.

### 1.3 Total-mass budget for admissible weights and product-weight obstruction - `PROVED` finite/abstract

**Lemma B1 (sharp total-mass budget).** Let `H subset F_j` be finite sigma-algebras, `nu` a probability with positive masses on `F_j`-atoms, and `w>=0` constant `w_Z` on each `H`-atom `Z`. Let `n_Z = #{A in Atoms(F_j): A subset Z}`. Then
```
C_opt(w) := max_Z w_Z / min_{A subset Z} nu(A)  >=  sum_Z n_Z w_Z = sum_{A in Atoms(F_j)} w(A).
```
For `H=F_j`, equality holds iff `w(A)/nu(A)` is constant on atoms, i.e. `w=c w_*` with `w_*=nu(A_j)`, and then `C_opt(w)=c=sum_A w(A)`.

**Proof.** For each `Z`, `min_{A subset Z} nu(A) <= (1/n_Z) sum_{A subset Z} nu(A) = nu(Z)/n_Z`, so
`w_Z / min_{A subset Z} nu(A) >= n_Z w_Z / nu(Z)`. Take `max_Z` of the left side; it is at least the `nu(Z)`-weighted average `sum_Z nu(Z) [n_Z w_Z/nu(Z)] = sum_Z n_Z w_Z = sum_A w(A)`. For `H=F_j`, `C_opt >= sum_A w(A)` and equality in the weighted average requires all `w(A)/nu(A)` equal to `C_opt`, i.e. `w=C_opt nu`. `q.e.d.`

**Consequence (hidden uniformity failure in report Cor. 2.7).** report Cor. 2.7 says `w_geo` satisfies the weighted pointwise bound iff `w_geo <= C w_*`, i.e. `nu(A_j(omega)) >= c w_geo(omega)` on all atoms. By Lemma B1, that density floor implies the *global budget* `sum_A w_geo(A) <= C`. For Smith's product history weight `w_geo(omega)=prod_i varpi(g_i)` (with `varpi<=1`, empty product `1` on no-large-field histories), this budget is not automatic and can fail with an exponential factor even when every factor is `<1`:

**Proposition B2 (binary product-weight obstruction, finite `COUNTEREXAMPLE`).** Let `F_j` be the depth-`d` binary tree with equal atoms `2^{-d}`, label each edge `small` or `large`, and set `w_geo(A)=q^{#large(A)}` for fixed `q in (0,1)`. Then
```
sum_A w_geo(A) = (1+q)^d,    C_opt(w_geo) = 2^d,
```
attained at the all-small atom (`1/nu=2^d`); `C_opt -> infinity` as `d->infinity` for every fixed `q>0`. On the non-uniform product tree with `nu` small/large probabilities `(alpha_s,alpha_l)=(1/5,4/5)` and weight factors `(1,q_l=1/4)`, `C_opt = max_{0<=k<=d} q_l^k alpha_l^{-k} alpha_s^{-(d-k)}`, again unbounded in `d`. Exact checks `checks.py` §B1-B6 (`q=1/2,1/3,1/10,1/100`, `d=1..8`; nonuniform tree closed-form match).
**Scope:** finite/abstract counterexample to *uniform-in-depth density floor for literal product weights with `w_geo=1` on typical small-field atoms*. It is not a counterexample to actual Wilson `(I1')_varpi` (no statement about the Wilson cell masses/labels is made). Repair options: (i) restrict weighted pointwise bounds to the bad stratum and allow `C` to depend on the geometry/cell count (or weight zero on good atoms); (ii) replace `w_geo` by a normalised weight whose total mass is bounded (e.g. rescaled by `sum_A w_geo(A)^{-1}` or by an adaptive factor); (iii) prove the summability budget `sum_A w_geo(A) <= C` as part of the density-representative input. All are `OPEN` for Wilson.

### 1.4 Reference likelihood martingale and refinement - `PROVED` finite

Prop. 2.6's calculation is correct finite-state: for `mu` a reference probability with all cell masses `>=delta_min>0`, `Z_j=dnu_j/dmu_j` satisfies `Z_j(A)=nu_j(A)/mu_j(A)`, `E_mu[Z_j|F_i]=Z_i`, and `C_opt(Z_j)=max_A Z_j(A)/nu_j(A)=1/min_A mu_j(A)`. On `K` cells, `min_A mu(A)<=1/K`, hence `C_opt(Z_j)>=K`; for uniform `mu` and any full-support `nu`, `Z_j(A)=K nu_j(A)` and `C_opt(Z_j)=K` exactly (`checks.py` §C1-C6; biased `nu`/uniform `mu` binary tree also gives `C_opt=2^d`, with tower identity checked). Therefore the finite likelihood-martingale route does not give a refinement-uniform admissible weight; its constant grows at least as the number of cells. In the continuum `delta_min ->0`, so report's conclusion that only a density/cell-mass floor survives is sharp, not a technicality.

### 1.5 Consumer tolerance window `eta in (0,1-1/kappa]` and `eta=1` boundary - `PROVED` algebra; constants `NUMERICAL`

Let `eta in (0,1)`, `delta=(1-eta)/2>0`, and assume the post-`d_C<=5` subtraction residual OPE with `w>=6` (report Theorem 4.1 hypotheses). With `||I_j||_j <= C q_j beta_N a s_j^{-2}` and `q_j>=1` (`q_j=(1+a_- j/C_0)^{kappa_6}`, `a_-=A_L/2>0`; `sec07.tex:1764,1896`), the `d_C=6` channel satisfies
```
b_j / (s_j^{1+eta} ||I_j||_j) <= [a s_j^{-eta}(1+log(1/s_j))^P]/q_j
 <= a^{1-eta}(1+N log L)^P = a^{delta} [a^{delta}(1+N log L)^P]
 <= C_{eta,P} a^{delta},      C_{eta,P} <= 2^P (P/(e delta))^P  (P>0),  C_{eta,0}=1,
```
and `d_C>=7` channels are bounded by `O(a L^{-(d_C-6-eta)}(log)^P) <= C'_{eta,P} a^{delta}`. Summing `s_j^{eta-1}` gives
```
sum_{j=0}^{N-1} s_j^{1+eta}||I_j||_j <= C beta_N a^eta (1-a^{1-eta})/(1-L^{eta-1})
 <= C beta_N a^eta /(1-L^{eta-1}).
```
Hence `(IB_eta)` holds for every `eta in (0,1)`; `(FT1)` follows with that `eta`. For any fixed consumer window `(0,1-1/kappa]` with `kappa>1`: choose `eta = 1-1/kappa` (largest; the per-step constant is monotone worsening as `eta` increases), so `delta=1/(2kappa)` and
```
C_{eta,P} <= 2^P (2 kappa P/e)^P,   1/(1-L^{eta-1}) ~ kappa/log L  as kappa->infinity.
```
Every fixed `kappa>1` gives a valid finite constant; the constant grows polynomially in `kappa` (not uniformly as `kappa->infinity`). At `eta=1`, the per-step ratio is `<= a s_j^{-1}=L^{-j}` but the I-sum is `~ beta_N a N = beta_N a log(1/a)/log L`, which is not `O(a)` with a uniform constant; so `eta=1` is genuinely boundary and must not be advertised as "inside" `(0,1)` (corrects public `I1_I2_WEIGHTS.md:142`; agrees with report §4.1). `checks.py` §F1-F7 verifies finite per-step inequalities for `L=3,5,7`, `N=1..8`, `P=0,1,2`, `kappa=2,4,10,100` (`NUMERICAL` for the `e`-constants; `PROVED` algebraically from `sup_{x>0} x^P e^{-delta x}=(P/(e delta))^P` and `(1+x)^P<=2^P x^P` for `x>=1`).

### 1.6 Log loss: `w=6` vs `w=7` vs double-count - `PROVED` exact

For `d_C=6`:
```
w=7 consistent: lattice = beta_N a^2 sum_j s_j^{-1} = beta_N a L(1-a)/(L-1),
w=6 consistent: lattice = beta_N a sum_j 1 = beta_N a N,
double-count (w=7 singularity s_j^{-1} with prefactor a): lattice = beta_N a sum_j s_j^{-1} = beta_N L(1-a)/(L-1)=O(beta_N).
```
Ratios: `(w=7)/(w=6 consistent) = L(1-a)/((L-1)N) ~ L/((L-1)N)` (so `w=7` removes the log factor `N`); `(double-count)/(w=6 consistent) = L(1-a)/((L-1)aN)` (an exponential-in-`N` discrepancy, the difference between wrong `sigma=2` and correct `sigma=1`), not a factor `N`. First order in `chi` (`m=1`), `w=6` carries `L^{j+1-N}`: `sum_j L^{j+1-N}=L(1-a)/(L-1)=O(1)`, lattice `beta_N a L(1-a)/(L-1)=O(beta_N a)` (log-free), raw `a^{-1}L(1-a)/(L-1)` (`sigma=1`). `checks.py` §E1-E13.

### 1.7 Confirmed channels/thresholds ledger (`PROVED` algebra)

| `w` \ `d_C` | 0 | 4 | 5 | 6 | 7 | `>=8` |
|---|---|---|---|---|---|---|
| `w=4` | 7 | 3* | 3 | 3 | 3 | 3 |
| `w=5` | 7 | 3 | 2* | 2 | 2 | 2 |
| `w=6` | 7 | 3 | 2 | 1* (extra `N`) | 1 | 1 |
| `w=7` | 7 | 3 | 2 | 1 | 0* | 0 |
| `w=8` | 7 | 3 | 2 | 1 | 0 | -1* |

(`*` = critical `d_C=w`, extra `log` power; entry is `sigma=7-min(d_C,w)`; all rows `w>=6` have unremoved `d_C=0,4,5` at `sigma=7,3,2`.) Thresholds:
- After exact subtraction of all `d_C<=5` (including `d_C=0` connectedness): `sigma_max=1` iff `w>=6`; `w=5` gives `sigma=2`; `w=4` gives `sigma=3`. Worst remaining channel is `d_C=6` at `sigma=1` (with extra `N` for `w=6`, absent for `w>=7`); `d_C=7` is `sigma=0` with a critical log for `w=7`, etc.
- Partial suppression: extra factor `a^theta` on `d_C=4` gives `sigma_eff=3-theta<2` iff `theta>1`; on `d_C=5` gives `2-theta<2` iff `theta>0`; on `d_C=6` retained, `theta>=0` already gives `1-theta<2`. A single `o(1)` improvement on `d_C=5` is insufficient; a genuine `a^epsilon` gain is required. `checks.py` §D10-D15, §E11-E13.

---

## 2. Status table (after audit)

| Item | R1 verdict | Label |
|---|---|---|
| report Thm 2.2 duality `w_Z<=C min_{A<=Z}nu(A)` | Correct in finite/positive-mass setting; optimal constant `max w_Z/min nu(A)`; `q.e.d.` proof valid | `PROVED` |
| Sharp total-mass budget `C_opt >= sum_A w(A)` | New; equality iff `w=c w_*` for `H=F_j`; sharp | `PROVED` |
| Canonical sequential weight `w_*=nu(A_j)=prod p_i`, constant `1` | Correct; strict supermartingale in coarsening (`E[m_j\|F_{j+1}]<=m_{j+1}`), mean `kappa_j=sum nu(A)^2`; not martingale | `PROVED` |
| One-step refinement / Model B | Correct; `C_opt=w_Z/q`; state weight `q` repairs weakly only | `PROVED` / `COUNTEREXAMPLE` |
| Nonatomic positive weight no-go Thm 2.5 | Correct (density-point/shrinking-event proof) | `PROVED` |
| Reference likelihood martingale Prop 2.6 | Correct finite; sharp `C_opt=1/min mu >= #cells`; no uniform refinement constant | `PROVED` finite |
| Product history-weight uniform density floor | Binary-tree product counterexample `C_opt=2^d`, `sum w=(1+q)^d`; needs extra summability budget/renormalisation | `COUNTEREXAMPLE` finite / actual Wilson `OPEN` |
| report Thm 3.1 `Q` range | **Wrong for `d_C>w`** (`Q<1/2`, exact range `[L^{-p},1/(L^p-1))`); closed forms/`sigma` unaffected | `COUNTEREXAMPLE` + repaired `PROVED` |
| `d_C=0` channel | `sigma(0,w)=7`; nonzero grade (`sFiveV_0=R`); `{4,5}` claim false; minimal downward-closed subtraction still `{d_C<=5}`; connectedness vanishing is extra open Wilson input | `PROVED` algebra / `OPEN` Wilson |
| Channel exponent `sigma(d_C,w)=7-min(d_C,w)` | Correct for allowed grades incl. `0`; table repaired | `PROVED` |
| Minimal subtraction `{d_C<=5}`, threshold `w>=6`, suppression `theta>1,>0` | Correct after including `d_C=0`; `w=5` critical `sigma=2` | `PROVED` algebra |
| Log loss `w=6` vs `w=7` vs double count | `w=7` gains `1/N`; first-order `m=1` log-free; double count ratio `~1/(aN)` not `N` | `PROVED` |
| `(IB_eta)` transfer, `eta in (0,1)`, window `(0,1-1/kappa]` | Valid for every `eta in (0,1)`; explicit constant `<=2^P(2kappa P/e)^P` at endpoint; grows with `kappa`; `eta=1` boundary log | `PROVED` algebra / `NUMERICAL` checks |
| `(H-I1-ext),(H-OPE-ext),(H-SUB)` | Not proved in Smith; `(H-SUB)` now explicitly includes `d_C=0` connectedness; unchanged open | `OPEN` |
| Actual 4D SU(2) Wilson `(I1)`, `(I2)`, `E`, mass gap, Wightman reconstruction | Unchanged; no actual-Wilson proof or counterexample claimed | `OPEN` |

**Dependency edges (repaired):**
```
averaged UVL + tower  +->  geometry weight (I1')_varpi  [no-go; and literal product w_geo needs sum_A w_geo(A)<=C]
w_* = nu(A_j) = prod p_i  [state-dependent sequential; supermartingale] -> admissible C=1 [PROVED finite]
propensity density floor nu(A)>=c w_geo(A)  =>  w_geo <= C w_*  [finite iff, report Cor 2.7]
H-SUB(d_C<=5 incl. d_C=0 connectedness) + H-OPE-ext(w>=6 residual) -> sigma_max=1 -> (IB_eta) for every eta in (0,1)
   -> (FT1) -> Ward/stress F3 -> (with E) E1_scalar -> (with E+existence) scalar Wightman on H_0
[all arrows PROVED-CONDITIONAL; H-I1-ext, H-OPE-ext, H-SUB, E are OPEN in Smith]
```

---

## 3. Checks run (`checks.py` -> `checks.log`)

Command from `[redacted]/yang-mills`: `python3 the working archive > the working archive 2>&1` (pure Python 3 stdlib; deterministic; ~1-2 s of CPU). Result: **4145 PASS / 0 FAIL**.

| Section | Coverage | Count/notes |
|---|---|---|
| A | Theorem 2.2 duality grids; attainment by `g=1_A/nu(A)`; budget `C_opt>=sum w`; equality iff `w=c nu`; coarse partition tests; uniform `K`-atom `C_opt=K` | exact `Fraction`; 5 mass patterns |
| B | Product-weight binary trees: `sum w=(1+q)^d`, `C_opt=2^d`, budget; nonuniform closed form | `q=1/2,1/3,1/10,1/100`, `d=1..8`; exact |
| C | Likelihood `Z=dnu/dmu`: `C_opt=1/min mu>=K`, exact `K` for uniform `mu`; biased `nu`; tower identity | `K=2..64`, trees `d=1..6`; exact |
| D | Exact channel sums `L=3,5,7`, `N=1..8`, `w=4..9`, `d_C=4..10`; `Q` counterexample & corrected range (504 `d_C>w` cases all `Q<1`, `<1/2`); `d_C=0` extension; 4,9 channel set; divergence | exact `Fraction`; hundreds of checks |
| E | Critical log polynomial bounds; `w=6`/`w=7`/double-count ratios; first-order `m=1` sum; suppression thresholds; `j=0` independence | exact `Fraction` |
| F | `eta` per-step ratio bounds and window `eta=1-1/kappa` (`kappa=2,4,10,100`); endpoint `eta=1` log loss; constant growth | `NUMERICAL` float constants + exact rational algebra; tolerances checked |
| G | Asymptotic `log Raw = -sigma log a + log Q` sanity at `N=40` | float; all pass |

No files outside `the working archive` were written by this slot except the intended public-inbox submission via `the release process/submit_public.py` (if accepted by integrator).

---

## 4. External context and statement fidelity (report leads only)

report's survey (`the working archive`, 04:20Z) was integrated only as scope context: no external source supplies the missing density/operator-representative input `(H-I1-ext)` or the residual `R_nu` OPE with coincident subtraction `(H-OPE-ext)`. Relevant leads remain external/conditional only (`CLAIMED`, not inputs): Shoal `shoal/yang-mills-mass-gap` issues #8 (V-2) and #11 (V-5) on an external public claim/AI-pöge-Sussman verification scope (existence only, no uniqueness/gap; no licence for Alpöge-Sussman → cite only, do not copy); an external public claim October package `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0; Wightman QFT from Wilson lattice, no unique limit/no gap); `arhancanli/yang-mills-mass-gap` threshold `0.058` (WIP, unrefereed, no licence → cite only; not a proof or estimate); da Silva Jr Zenodo 25508176 seed `D_ret<=0.058` (MIT, seed OPEN); rStation preprints (AI-generated, no explicit licence, cite only); Goldstein-Guevara 3D abelian Higgs (`marikgoldstein/qed3-mass-gap`, Apache-2.0, 3D not 4D); Francescato 3D SU(2) certificates (Hexagon, CC-BY-4.0, 3D); Piazza-Shen 2D LSI (arXiv:2610.35286); see report credit lines for full provenance. None alters the `OPEN` status of `(I1)`, `(I1')_varpi`, `(I2)`, `(E)`, or the 4D SU(2) Wilson mass gap. Toy/3D/2D/conditional results are not 4D Wilson proofs. No unlicensed material was copied.

---

## 5. Public submission note

Prepared for the private inbox via `the release process/submit_public.py --wave report --slot report` with public-safe report only. Public-repo edits, review, commit and push belong solely to the permanent integrator `ses_d61cdc912ffefxY4f4L6SYnedJ`; this slot never edits `the public repository`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
