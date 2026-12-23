# report - C13 Formalization/Reproducibility 1: machine-checked rational/finite core for `X_avg`/H2/BL, pinning, and low-dimensional testbeds

**Slot:** report (Campaign C13, F1 Formalization/Reproducibility 1) · **Wave:** report · **Date:** 2026-12-23
**Deliverables:** `REPORT.md`; `statement_fidelity.md`; `lean/YM/W38_219/Core.lean` (new, 62 kernel-checked theorems); `lean/YM/W38_219/AxiomAudit.lean`; `build/` baseline sandbox; `checks.py` → `checks.log` (**52 PASS / 0 FAIL**, exact `Fraction` + source audit); `compile_core.log` (`exit_core=0`); `axiom_audit.log` (62 lines, standard axioms only); `submission.log`.

## 0. Verdict at a glance

1. **Machine-checked core delivered.** `Core.lean` adds **62 Lean 4 theorems** over Lean core `Rat`/`Nat` on top of the existing public rational baseline `YM.report.SDPIGramUpgrades` (which imports `YM.report.SDPIGram`); single import, no Mathlib, no Mathlib oleans needed. `compile_core.log` exit 0; `axiom_audit.log` 62 lines: 60 depend only on `[propext, Classical.choice, Quot.sound]`, 2 `decide` arithmetic theorems depend on no axioms; zero `sorryAx`; banned-token scan of our source all zero.
2. **New strong theorem (consumer upgrade).** `sharpCB_gram` formalizes the report sharp general-block R9 closure `C_B^*(n) = (1+K0/n)(1+(u/m)K1/(n-K1))` under only `n>K1`, `m>0` (dropping the baseline's `K0+2K1<=n`); `sharpCB_le_lean` proves it is no worse than the old public `C_B^{lean}`; `opt_threshold_sharp` formalizes the sharp `/4` threshold `K1*=n0(1-a)^2/[4(1+a)]` (`=1/2` at `n0=2,a=0`); `opt_stationary_unique_sharp` proves uniqueness of the interior stationary root.
3. **New exact obstruction certified.** `g0_dilation_counterexample` proves in Lean, for every rational `n>=2`, `(2(n+1)/(2n+1))^4 > 1+2/n`, formalizing report's counterexample to the public `GAUSSIAN_4D_ALLCHAOS` §2.1 cube-dilation counting lemma; concrete ratios `1296/625` (`n=2`), `10000/6561` (`n=4`), `1336336/1185921` (`n=16`) are also proved.
4. **Exact low-D separator certificates.** Lean proves the 2D Z2 tube rational core: `eps(m)=m^4/(1+m^4+m^8)`, `eps(1/2)=16/273`, `2 eps(m)<=2/3` (uniform normalized p=1 bound `B=2/3`), `||S||=2L_x eps` values `128/273, 64/91, 256/273`; the product-block gap-count engine `(2n+1)nu(g)<=2m(g)` and its list-sum/rational consumers; and the 1D iid shifted-class constants (`eps_1..eps_4 = 1/5,9/25,61/125,369/625`; `1-(8/9)^4=2465/6561`, `8eps<4`).
5. **Independent exact rational rank certificate.** `checks.py` computes in exact `Fraction` arithmetic the 1D periodic Ising block-product operator `D_x=M_x-P_T` at `L=4,n=1,t=1/10` (fine cycle `M=8`, coarse dim `16`, cube `x=0` and `x=1`): exact ranks are **8** (`|T|=1`) and **4** (`|T|=2`), with entrywise identity `D_x=(I-P_T)M_x(I-P_T)`. This reproduces report §4 and gives an executable refutation of the retired `rank(D_x)<=q^2=4` boundary-rank claim (`2^{L-|T|}`).
6. **Inherited constant/statement audit.** Confirmed and formally encoded: report `/4` supersedes report `/16`; report corrected overlap row sums (`W_actual(4)=1535`, not report's `2145`; corrected `R_w=4n'^3-18n'^2+28n'-15`, `R_w(4)=65`) with strict chain `16R_w < W_actual < 64 n'^3` proved for all rational `n'`; report `C_sec` finite values `79/20, 4019/576, 730531/69632` and limit `18`; `C_cover=9`. Working Lean tree audit (`lean/YM/`, 90 files, comments stripped): exactly 3 actual `sorry` tokens in 2 files (`ChallengeV02/YMChallengeV02.lean` 1, `report/Target.lean` 2), matching the report baseline; no other banned code tokens.
7. **Scope.** All new statements are finite/rational algebra, formal series-free exact certificates, or exact model-class results (1D Ising, 2D Z2 toy tube, product-Gaussian/RP/constrained Gaussian obstructions, product-block ANOVA count, generic rational consumer). None proves actual 4D SU(2) Wilson `(X_avg)`, `(BL)`, `(H2)`, pinning/fibre gap, or mass gap; those remain open. This is a formalization/reproducibility deliverable, not a Wilson existence or gap proof.

## 1. Files and reproduction

```sh
# 1. baseline oleans (copies of existing public/shared files in build/, read-only provenance)
cd the working archive
TOOL=.elan/toolchains/leanprover--lean4---v4.37.0-rc2/bin
LEAN_PATH=. $TOOL/lean -o YM/report/SDPIGram.olean YM/report/SDPIGram.lean
LEAN_PATH=. $TOOL/lean -o YM/report/SDPIGramUpgrades.olean YM/report/SDPIGramUpgrades.lean
# 2. new core + axiom audit
cd ../lean
LEAN_PATH=../build $TOOL/lean -o ../build/YM/W38_219/Core.olean YM/W38_219/Core.lean \
  > ../compile_core.log 2>&1; echo exit_core=$? >> ../compile_core.log
LEAN_PATH=../build $TOOL/lean YM/W38_219/AxiomAudit.lean > ../axiom_audit.log 2>&1
# 3. exact checks (pure stdlib, deterministic)
cd .. && python3 checks.py > checks.log 2>&1; echo exit=$?
```

`checks.py` uses `fractions.Fraction` only, no file writes outside our log, no network. `checks.log` reports **52 PASS / 0 FAIL**; `statement_fidelity.md` maps every theorem name to its source and exact statement; `build/` contains read-only baseline copies with sha256 recorded in `checks.log`.

## 2. New Lean theorem package (`lean/YM/W38_219/Core.lean`)

### 2.1 R9 sharp closure and optimizer (11 theorems)

Source: report §§1-3 (sharp general-block inequality `delta^2<=alpha beta kappa`, sharpened conditional closure, `/4` threshold).

- `sharpCB (u m K0 K1 n) = (1+K0/n)*(1+(u/m)*K1/(n-K1))`.
- `sharpCB_gram`: for a rational `Block2 B` with `D>0, S>0, Bc>=0`, `u>0, m>0, K0>=0, K1>=0, K1<n`, if `alpha<=u-m`, `beta0<=1+K0/n`, `kappa<=K1/n`, then `B.gramPSD Bc u (sharpCB u m K0 K1 n)`.
  Proof chain formalized: `beta = beta0/(1-kappa)`; `deltaSq = alpha*beta*kappa`; `alpha/(u-alpha) <= (u-m)/m` (`rat_alpha_ratio_le`); `1 + alpha kappa/(u-alpha) <= (1+(r-1)kappa)/(1-kappa) = 1+r kappa/(1-kappa)`; monotonicity `kappa/(1-kappa) <= q/(1-q)` for `0<=kappa<=q<1` (`rat_div_le_div_one_sub`); substitute `q=K1/n` and cancel `n/(n-K1)=1/(1-K1/n)`; finish with public `gramPSD_iff_gramCB`. No `K0+2K1<=n` and no `K2` hypothesis.
- `sharpCB_mul_sub_one`: exact `n(sharpCB-1) = (K0+rK1) + r(K0+K1)K1/(n-K1)` (`r=u/m`), so `K_inf=K0+rK1` is the exact first-order constant.
- `sharpCB_le_lean`: under the public baseline validity `K0+2K1<=n`, `K1<n`, `0<K0?` (K0>=0), `u,m>0`, the new constant is `<= 1+(K0+2K1+4uK1/m)/n`. Proof is the rational bracket `b*(2+r(3-a)-(2+4r)b)>=0` with `a=K0/n`, `b=K1/n<= (1-a)/2`, `r=u/m`.
- `K1star4 (n0 a) = n0*(1-a)^2/(4*(1+a))`; `opt_threshold_sharp`: for `n0>0, 0<=a<1`, `2 K1(1+a)/n0 <= (1-a)^2/2 <-> K1 <= K1star4 n0 a`.
- `optStat n0 K1 u0 m := n0*m^2 = 2*K1*u0*(u0+m)`; `opt_stationary_unique_sharp`: at most one positive stationary root when `n0,K1,u0>0`.
- Calibrations `K1star4_example: K1star4 2 0 = 1/2`, `sharpCB_example: sharpCB 2 1 0 1 2 = 3`.

### 2.2 `X_avg` shifted-class iid Gaussian constants (6 theorems)

Source: report `XAVG_BLOCKFACTOR` Propositions 2.1; report `XAVG_CLASSIFY` §3.
- `rat_one_sub_pow_ge` proves Bernoulli `1-kx <= (1-x)^k` for `0<=x<=1` over `Rat`; `epsIid_le` derives `epsIid n k = 1-(n/(n+1))^k <= k/n`.
- `epsIid_4_values`: `1/5, 9/25, 61/125, 369/625` (d=4 shifted classes `k=1..4` at `n=4`).
- `epsIidD_8_4`: `1-(8/9)^4 = 2465/6561`; `epsIidD_8_4_np_lt`: `8*2465/6561 < 4` (`=3.00564...`); `epsIidD_8_3_np_lt`: `8*(217/729) < 3`.

### 2.3 Product-block gap-count engine (3 theorems)

Source: report Theorem 3.1 eq (3.5).
- `mgap n g = if g<=n then 2g else 2n+1`; `ngap n g = if g<=n then (if g=n then 1 else 0) else 2`.
- `gap_ineq`: for all `n>=1,g>=1`, `(2n+1)*ngap n g <= 2*mgap n g` (three cases `g<n`, `g=n`, `g>n`).
- `gap_sum_ineq`: list-sum inequality over arbitrary gap lists; `gap_count_bound`: `(2n+1)N<=2D => N<=2D/(2n+1)`.
This is the exact finite combinatorial core of the d=1 full-`L²` product-block theorem giving `eps_X<=2/(n'+1)`; it does not assert the measure-theoretic ANOVA step in Lean.

### 2.4 RP / coarse-product / constrained hidden-fibre leakage (8 theorems)

Source: report `XAVG_RP`, report `XAVG_BLOCKFACTOR`, report `XAVG_CLASSIFY` §5.
- Rational definitions `deltaRP, deltaProd, deltaConstrained`; at `V=N/16` and `N!=0`:
  `deltaRP N (N/16) = 120/(713N)`; `deltaProd N (N/16) = 240/(271N-256)`; `deltaConstrained N (N/16) = 240/(17N)`.
- Exact norm identities: `deltaRP*(N/16)^2/2 = 15N/45632`; `deltaConstrained*(N/16)^2 = 15N/272`; `deltaProd*(N/16)^2 = 15N^2/[16(271N-256)]`.
- `constrained_eps_lower`: `q<=1/16 => 15/32 <= (1-q)/2`; `cross_diag_identity`: `(V^2-V)/V = V-1` (intra-cube cross/diag ratio).
These certify the exact constants of the three non-Wilson obstruction classes (`COUNTEREXAMPLE` models, not Wilson).

### 2.5 2D Z2 tube exact separator (7 theorems)

Source: report all-`L_x` tube theorem; report finite certificates; report/216 numeric tables.
- `tubeEps m = m^4/(1+m^4+(m^4)^2)`; `tubeNorm Lx m = 2*Lx*tubeEps m`.
- `tubeEps_half`: `tubeEps (1/2) = 16/273`.
- `tube_identity`: `2/3 - 2*tubeEps m = 2*(1-m^4)^2/(3*(1+m^4+(m^4)^2))`; `tube_np_eps_le`: `2*tubeEps m <= 2/3` for all rational `m` (uniform `B=2/3` normalized p=1 `(X_avg)`).
- `tubeNorm_4_half = 128/273`, `tubeNorm_6_half = 64/91`, `tubeNorm_8_half = 256/273` (matches `||S||=32L_x/273` at `m=1/2`).
The Lean content is the exact rational formula/identities; the all-`L_x` operator identity `D_x=delta(m)(I-P_T)` and its measure-theoretic derivation remain report's operator-model theorem (`TOY`, `L_y=2`, not Wilson).

### 2.6 4D G0 cube-dilation counterexample (5 theorems)

Source: report §3 vs public `GAUSSIAN_4D_ALLCHAOS` §2.1.
- `g0Ratio n = (2(n+1)/(2n+1))^4`; `g0_count_ratio`: `16(n+1)^4/(2n+1)^4 = g0Ratio n`.
- `g0_dilation_counterexample`: for every rational `n>=2`, `1+2/n < g0Ratio n`. Proof: write `2(n+1)/(2n+1)=1+x`, `x=1/(2n+1)>=0`; expand `(1+x)^4 = 1+4x+6x^2+4x^3+x^4`; drop nonnegative `4x^3+x^4`; exact difference `(1+4x+6x^2)-(1+2/n) = 2(n-1)/(n(2n+1)^2) > 0` (formalized as `hdiff`).
- `g0Ratio_2 = 1296/625`, `g0Ratio_4 = 10000/6561`, `g0Ratio_16 = 1336336/1185921`.
This proves the published candidate counting inequality `(1+2/n)N'(S_alpha) >= 16N^c(S_beta)` is false for all `n>=2` (`COUNTEREXAMPLE` to the lemma/proof, not to the target bound `C_B<=1+2/n`, and not a Wilson statement).

### 2.7 Seam/overlap polynomials and `C_sec` finite values (19 theorems)

Source: report §1 (correcting earlier working reports), report §2 (d=4, `rho=1/2`).
- `Rw np = 4np^3-18np^2+28np-15`, `Wactual np = 64np^3-216np^2+248np-97`; values at `n'=2,4,6,8` are `1,65,369,1105` and `47,1535,7439,20831`.
- For all rational `np`: `16*Rw np < Wactual np` (completed square `72(np-25/18)^2+37/9>0`), `Wactual np < 64np^3` (`216(np-31/54)^2+697/27>0`), and `16*Rw np < 64np^3` (`16(18(np-7/9)^2+37/9)>0`).
- `Gcs np r = (np-2r-1)(np-2r)^3`, `Tcs np=(np+1)np^3`; `Csec_4_half = 79/20`, `Csec_8_half = 4019/576`, `Csec_16_half = 730531/69632`; `csec_limit_d4_half`: `2(4+1-1/2)/(1-1/2)=18`; `csec_cover_limit_d4_half`: `(1-1/2)*18=9`; `csec_ratios`: `1 < 79/20 < 4019/576 < 730531/69632`.

### 2.8 Pinning and boundary rank (3 theorems)

Source: report Prop. 1; report/164 §4.
- `pinning_ratio_le`: if `E'>0`, `(M/np)*Var <= E'` with `M,np>0`, then `Var/E' <= np/M` (scalar conditional-independence pinning bound; product law attains equality).
- `boundary_rank_values`: `2^3=8, 2^2=4, 2^5=32, 2^4=16`; `boundary_rank_exceeds_q2: 4 < 2^3`. Exact matrix rank `8/4` at `L=4` is certified by `checks.py`.

## 3. Exact testbed tables for mass-gap routeI (consolidated)

### 3.1 Low-dimensional BL vs normalized `(X_avg)` separator table

| Model | Exact quantity | Value / identity | Status | Evidence |
|---|---|---|---|---|
| 1D Ising block-product (`M=2L`, `L=4`, `n=1`, `t=1/10`) | `rank_Q(D_x)` even `x=0`, `|T|=1` | **8** (`2^{L-|T|}`; kills `<=q^2=4`) | `COUNTEREXAMPLE` / exact rational | `checks.py` §9; report |
| same, odd `x=1`, `|T|=2` | `rank_Q(D_x)` | **4** (`2^{L-|T|}`) | exact rational | `checks.py` §9 |
| same | `D_x=(I-P_T)M_x(I-P_T)` | entrywise true | `PROVED` finite | `checks.py` §9 |
| 1D Ising block-product, uniform `L` | `||S||` linear `->infty` while normalized `(X_avg)` bounded | `q_n(t)L`, `eps_X<=1`, mode ratio `L`-indep (report; analytic core not re-formalized here) | source `PROVED`; Lean scope note | report §4 |
| 1D periodic Ising, `L=4,n=1,t=1/10` | exact coarse law `mu^c(c)` | `prod(1+tc_y)(1+t^L F)/(2^L(1+t^{2L}))` | exact check (report/167) | used by rank certificate |
| Product-block ANOVA engine | gap inequality `(2n+1)nu(g)<=2m(g)` | all `n>=1,g>=1`; list-sum consumer | `PROVED` Lean | `gap_ineq`, `gap_sum_ineq`, `gap_count_bound` |
| 1D iid shifted classes `n=4` | `eps_k` (`k=1..4`) | `1/5, 9/25, 61/125, 369/625`; `eps<=k/n` | `PROVED` Lean | `epsIid_le`, `epsIid_4_values` |
| d=4 iid Gaussian `n=4` (`n'=8`) | `eps_X^{iid}` | `2465/6561`; `n'eps=19720/6561=3.00564<4` | `PROVED` Lean | `epsIidD_8_4`, `epsIidD_8_4_np_lt` |

### 3.2 2D Z2 toy tube exact separator (`m=tanh beta`; block `b=2`, `n'=2`, `L_x` even)

| `m` | `eps(m)=m^4/(1+m^4+m^8)` | `2 eps(m) <= 2/3` | `||S||` values | `C_∂=||S||/n'` |
|---|---|---|---|---|
| `1/2` | `16/273` | yes | `L_x=4: 128/273`; `6: 192/273=64/91`; `8: 256/273` | grows `=L_x 16/273` |

`PROVED` rational core in Lean (`tubeEps_half`, `tube_identity`, `tube_np_eps_le`, `tubeNorm_*_half`); source all-`L_x` operator theorem report (`TOY`, sub-legal `L_y=2`, not 4D Wilson).

### 3.3 Exact leakage obstruction constants (non-Wilson Gaussian/constrained classes; `q=V/N=1/16`)

| Class | `delta` at `q=1/16` | exact norm lower bound | limit constant | Lean |
|---|---|---|---|---|
| RP all-to-all Gaussian | `120/(713N)` | `delta*(N/16)^2/2 = 15N/45632` | `15/45632` per `N` | `deltaRP_q16`, `deltaRP_q16_norm` |
| Coarse-product hidden fibre | `240/(271N-256)` | `delta*(N/16)^2 = 15N^2/[16(271N-256)]` | `15N/4336` leading | `deltaProd_q16`, `deltaProd_q16_norm` |
| Constrained hidden fibre | `240/(17N)` | `delta*(N/16)^2 = 15N/272` | `(15/272)(n')^4`; `eps>=15/32` | `deltaConstrained_q16_norm`, `constrained_eps_lower` |
| Cross/diag ratio | `(V^2-V)/V = V-1` | exact | - | `cross_diag_identity` |

### 3.4 G0 counting counterexample table

| `n` | `N'=(2n+1)^4` | `N^c=(n+1)^4` | `R_max=(2(n+1)/(2n+1))^4` | `1+2/n` | Lean |
|---:|---:|---:|---:|---:|---|
| 2 | `625` | `81` | `1296/625=2.0736` | `2` | `g0Ratio_2`, theorem |
| 4 | `6561` | `625` | `10000/6561=1.524158` | `1.5` | `g0Ratio_4`, theorem |
| 16 | `1185921` | `83521` | `1336336/1185921=1.126834` | `1.125` | `g0Ratio_16`, theorem |

### 3.5 Seam/overlap and `C_sec` tables

| `n'` | `R_w` | `16R_w` | `W_actual` | `64n'^3` | source correction |
|---:|---:|---:|---:|---:|---|
| 2 | `1` | `16` | `47` | `512` | report |
| 4 | `65` | `1040` | `1535` | `4096` | report had `2145`; report typo `175` |
| 6 | `369` | `5904` | `7439` | `13824` | report |
| 8 | `1105` | `17680` | `20831` | `32768` | report |
| any rational `np` | - | - | `16R_w < W_actual < 64np^3` | - | `Rw_16_lt_Wactual`, `Wactual_lt_64`, `Rw_16_lt_64` |

| d=4, `rho=1/2`, `n'` | `C_sec^{(1)}` | exact value | Lean |
|---:|---|---|---|
| 4 | `4*(1-(1/2)*8/320)` | `79/20=3.95` | `Csec_4_half` |
| 8 | `8*(1-(1/2)*1178/4608)` | `4019/576=6.97743` | `Csec_8_half` |
| 16 | `16*(1-(1/2)*(383581/8)/69632)` | `730531/69632=10.49131` | `Csec_16_half` |
| limit | `2(d+1-rho)/(1-rho)` | `18`; `C_cover=9` | `csec_limit_d4_half`, `csec_cover_limit_d4_half` |

## 4. Red-team audit (what these results do and do not establish)

1. **Axiom/source audit.** `AxiomAudit.lean` prints all 62 names; 60 show `[propext, Classical.choice, Quot.sound]`, 2 are axiom-free; no `sorryAx`, no `Lean.ofReduceBool`. `checks.py` independently checks banned tokens (0), single import, 62 audit lines, compile exit 0. `statement_fidelity.md` gives source-to-theorem mapping; no theorem is mislabeled as a Wilson result.
2. **Statement-fidelity traps checked.**
   - `sharpCB_gram` is a *conditional consumer*: its three inequalities are measure-side inputs; no actual Wilson estimate. It strengthens public `conditional_gram_closure`, not the Wilson wall.
   - `epsIid_le` proves `eps_k<=k/n`, not a measure statement about a Gibbs law; report total `eps_X` for arbitrary `d` is a weighted sum identity outside Lean beyond the `d=4,n=4` exact value and inequality.
   - `Csec_*` Lean theorems evaluate the exact single-link box-erosion formula with explicit finite geometric sum; the geometric covering theorem (Lemmas A-D of report) and its product-ANOVA application remain text proofs, not formalized operator theory.
   - 2D Z2 tube values are the rational specialization of report's all-`L_x` operator identity on the `b_h`-even subspace (`TOY`, `L_y=2`); they are not a legal 4D or 4D-limit `p=1` proof (`8x2,n'=4` wraps, report).
   - G0 counterexample refutes the printed counting lemma `(1+2/n)N' >= 16N^c` for `n>=2` and the undercount `N'=(2n-1)^4`; it does **not** decide the bound `C_B<=1+2/n` for the 4D product Gaussian (corrected candidate `R_max(n)` proof open), nor actual Wilson.
   - 1D Ising rank certificate is an exact finite rational calculation at `L=4,n=1,t=1/10`; the `L=6` rank `32/16` is not recomputed in `checks.py` (report modular evidence; our Lean only proves the arithmetic `2^5=32,2^4=16`). The `L=4` exact rank `8>4` alone refutes the claimed universal bound `<=q^2=4`.
   - Pinning `pinning_ratio_le` is scalar algebra; the full conditional-independence ANOVA/pinning argument (report Prop. 1) and the failure of uniform pinning for `Jh>0` (path-coupled ladder) remain source theorems/counterexamples, not hidden in Lean.
3. **Errata inherited/flagged.** report's `/4` threshold supersedes report `/16` (formalized); report boundary erratum `K0+2K1+8K1/(1-a)` (`K0+10K1` at `a=0`); report corrects report `W(n')` (`2145`→`1535` at `n'=4`) and report `R_w` (`175`→`65`); earlier working reports finite `C_sec` checked (`79/20` etc.); earlier working reports `rank<=q^2` counterexample independently recomputed. No new erratum to the sources was found; inherited constant checks all pass in `checks.log`.
4. **Tree-audit note.** Comment-stripped scan of `lean/YM/` (90 files) finds exactly 3 `sorry` code tokens in 2 files (`ChallengeV02/YMChallengeV02.lean` 1, `report/Target.lean` 2); our new files are clean; public tree is not modified by this slot.
5. **Server-restart reproducibility.** Run commands are short, deterministic, pure stdlib; no dependency on network or external downloads. Local build sandbox only writes under `the working archive`.

## 5. Consumer bridge (mass-gap routeI / report-report usage)

- **Use `sharpCB_gram` instead of `conditional_gram_closure`** when consuming the rational Gram chain: it removes `K0+2K1<=n`, lowers the first-order leakage from `(2+4r)K1` to `rK1`, and `opt_threshold_sharp`/`opt_stationary_unique_sharp` formalize the `/4` optimizer core. `sharpCB_le_lean` certifies dominance over the old public `C_B^{lean}`. Consumers: Opening 20 / R9 and any report H2/existence consumer using the block-Gram chain; no re-proof of rational algebra needed.
- **Use `gap_ineq`/`gap_sum_ineq`/`gap_count_bound`** as the verified finite engine for report's d=1 product-block `(X_avg)` theorem and for any earlier working reports low-D product-block separator; `epsIid_*` give exact shifted-class constants for classwise `(SC_r)` consumers.
- **Use `g0_dilation_counterexample`** to block any earlier working reports consumer citing the public `GAUSSIAN_4D_ALLCHAOS` §2.1 cube-dilation lemma as proved; replace by the corrected ratio `R_max(n)` and treat the corrected counting inequality as open. Public docs should carry the correction (`(2n+1)^4`, not `(2n-1)^4`; eq (2.1) false for all `n>=2`).
- **Use `Rw_*`/`Wactual_*` and strict inequalities** to replace the stale earlier working reports seam row-sum constants in any boundary-layer/BL consumer; `Csec_*` values calibrate d=4 `rho=1/2` exact `(SC)` constants and the `18`/`9` limits.
- **Use tube theorems** for exact 2D Z2 toy separator arithmetic (`16/273`, `B=2/3`, `128/273`, `64/91`, `256/273`) in report C13 low-D testbed tables; pair with report operator theorem for the all-`L_x` identity.
- **Use `pinning_ratio_le` + exact rank certificate** in pinning/conditional-independence consumers and boundary-rank no-go audits; `rank=8>4` closes any remaining citation to the retired `q^2` finite-boundary-rank claim.
- **Integrator review path:** submit `the working archive` → `research/W38_219_C13_LEAN_CORE.md` with `--lean` files `lean/YM/W38_219/Core.lean`, `lean/YM/W38_219/AxiomAudit.lean` and `--extra` `checks.py`, `checks.log`, `statement_fidelity.md`, `compile_core.log`, `axiom_audit.log`; no edits to `the public repository` by this slot. `build/` sandbox files are for local olean reproduction, not proposed for public commit.

## 6. Labels

`PROVED`: 62 Lean 4 kernel-checked rational/finite theorems (`Core.lean`, standard axioms only / axiom-free `decide` arithmetic), plus exact `Fraction` identities and the exact `rank_Q(D_x)=8/4` certificate in `checks.py`, conditional on the stated hypotheses; `PROVED-CONDITIONAL`: consumer reading of `sharpCB_gram`/`pinning_ratio_le`/`gap_count_bound` for named measure-side inputs; `COUNTEREXAMPLE`: G0 cube-dilation lemma (`n>=2`), 1D Ising `rank<=q^2=4`, and the non-Wilson RP/coarse-product/constrained leakage classes; `OPEN`: actual 4D SU(2) Wilson `(X_avg)`, `(BL)`, `(H2)`, hidden-holonomy pinning/fibre gap, and mass gap.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
