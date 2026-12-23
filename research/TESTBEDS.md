# report - Certified Computation 3: exact low-dimensional testbeds and two reconciliation adjudications

**Slot:** report (Certified Computation 3) · **Wave:** report · **Workdir:** `the working archive`
**Deliverables:** this report; `testbeds.py` (pure Python 3 stdlib, deterministic, ~90 s); `logs/testbeds.log` (**74 PASS / 0 FAIL**; exact `Fraction`, exact polynomial, exact formal power series, and labelled float bisection).
**Labels:** `PROVED` = exact finite algebra / exact rational or formal-series verification here (and the stated general proof where given); `NUMERICAL` = float computation or bisection; `COUNTEREXAMPLE` = refutation of a stated formula/claim; `OPEN` = not established. All results are **low-dimensional / testbed / finite-group / single-plaquette**; none is a 4D SU(2) Wilson theorem.

---

## 0. Bottom line

1. **2D SU(2) torus normalization conflict is resolved (`PROVED` weight + `NUMERICAL` tables).** The exact fixed-label contraction on a 2D `n×n` torus (`n≥2`) has `F=n²` index loops and `E=2n²` links, hence weight `d_m^{F-E}=(m+1)^{-n²}` per plaquette label. Therefore
   \[
   Z_n^{(2)}(\beta)=e^{-\beta n^2}\sum_{m\ge0}\Big(\frac{a_m(\beta)}{m+1}\Big)^{n^2},
   \qquad a_m(\beta)=\frac{2(m+1)}{\beta}I_{m+1}(\beta),
   \]
   i.e. `Z_n ∝ Σ_m b_m^{n²}` with `b_m=I_{m+1}/I_1`. This confirms **report / report / report / report** and refutes **report** (`a_m^{n²}` missing `(m+1)^{-n²}`). The earlier working reports table and threshold `D_3=2/137` at `β≈2.7251056` are reproduced (max abs diff `4.9×10⁻⁶` vs rounded table); report's `β>1.12750` threshold is reproduced only by its erroneous `a_m^{n²}` formula. report MC `1.13235±0.00042` at `β=0.5,n=2` matches the exact `1.132683864`, not the erroneous `1.136664369`. **report §4 item 1 ("unresolved conflict") should be closed in favor of report/062.**
2. **report reconciliation item 6 (the `β¹⁰` "factor 1024" flag) is itself false (`COUNTEREXAMPLE` to the flag; `PROVED` formal series).** In report's own convention `r_1=I_2/I_1`, Bessel series gives `r_1=β/4-β³/96+β⁵/1536-…`, not `β/2`. Hence
   \[
   6r_1^{10}=6(\beta/4)^{10}+O(\beta^{12})=\frac{3}{524288}\beta^{10}+O(\beta^{12}),
   \]
   exactly report's printed coefficient `3/524288`, with **no** factor-1024 discrepancy. report's `r_1~β/2` is a conflation with `I_1~β/2`.
3. **Independent exact replication of four testbed classes (`PROVED` / `NUMERICAL`, 74 PASS):**
   - **1D Ising:** periodic/open partition functions, exact correlations, exact decimation `t→t²`, coarse law (4.1), and exact fine/coarse brute-force equality with report formulas (4.2)-(4.3) for `T₁,T₂` and positivity of `⟨F,SF⟩/L` (`M=8,n=1,2,t=1/10,3/10`, exact Fractions); `q_n(t)` sum-of-squares checked for `n=1..6`, 5 rational `t` (30/30); finite-`L` table approaches `q_1/2` from above at `t=0.1`.
   - **2D Z2 gauge:** exact `L=2` link enumeration gives `Z(t)=2^8(1+t^4)`, all 16 plaquette-subset correlation polynomials match `2^{2L²}(t^k+t^{L²-k})/(1+t^{L²})` (hence exact torus-area law and analyticity/no transition), and both wrapping loops have identically zero numerator. Scope: 2D gauge cannot test the 4D `n'^3` coherence obstruction.
   - **Gaussian product testbed:** exact Fraction Gaussian-polynomial computation reproduces `‖w_+‖²=‖w_-‖²=3/8`, `‖w_++w_-‖²=1/2`, `R_coh=(2/3)n'^3`, `A(g)=2+1/n'`, weighted quotient `n'/(4n'+2)`, `κ=1/(4n'^2+2n')`; higher even Hermite `K_m=(2^{m-1}-1)/2^{2m-2}` exact for `m=2,4,6,8`; sharp Gaussian SDPI constants `η=n'/(n'+1)`, `ε=1/(n'+1)` and conditional `ρ²=1/n'`. Note report's `2/(n'+1)` is not sharp at `n'=1` (product Gaussian attains `1/2`).
   - **Finite groups / single plaquette:** exact `Z_2,Z_3,Z_4` Fourier coefficients equal Bessel residue sums; `S_3` character orthogonality, commutator average `=1/d_ρ` (`e:18,c:18` pairs, no transposition commutators), and `n=1` torus partition `9/4` exact; SU(2) `W_1(r)=0` through `β²³`, rung-1 `r⁴` violation `19/1769472 β⁸ -7/1769472 β¹⁰ +373/424673280 β¹²`, and fixed-`N=1` truncated-density positivity threshold `β_c≈2.446918` (`2I_2/I_1=1`, `NUMERICAL`).
4. **Actual 4D SU(2) Wilson scope:** unchanged; every 4D target (`E`, `(H1)`, `(H2)`, `(B_tun)`, `p=1 (X_avg)`, mass gap) remains **OPEN**. No testbed result here is a 4D Wilson proof, upper bound, or counterexample.

---

## 1. Adjudication 1 - exact 2D SU(2) Wilson torus weight (`PROVED`)

On the `n×n` torus (`n≥2`) the dual plaquette graph is connected and every link is shared by two distinct plaquettes, so character orthogonality `∫χ_m(g)χ_{m'}(g^{-1})dg=δ_{mm'}` forces a common label `m` on all `F=n²` plaquettes. For fixed `m` (dimension `d=m+1`), each of the `E=2n²` link integrals contributes `d^{-1}` and each closed index loop contributes `d`. Exact union-find counting (`testbeds.py` §E; independent construction from corner pairings) gives:

| `n` | `F=n²` | `E=2n²` | index loops | exponent `loops−E` |
|---:|---:|---:|---:|---:|
| 2 | 4 | 8 | 4 | −4 |
| 3 | 9 | 18 | 9 | −9 |
| 4 | 16 | 32 | 16 | −16 |
| 5 | 25 | 50 | 25 | −25 |

Hence for every `n≥2` the fixed-label weight is `a_m^{n²} d_m^{-n²}=(a_m/(m+1))^{n²}`, and `Z=e^{-βn²}Σ_m (a_m/(m+1))^{n²}` (up to the stated Wilson normalization). The `n=1` torus is exceptional (commutator plaquette) but yields the same coefficient pattern `Z₁=Σ_m a_m/(m+1)`, verified in exact formal series: `Z₁=1+β/4+β²/6+5β³/192+β⁴/120+…` (`PROVED`), while the report `p_m=a_m/(m+1)²` toy gives `1+β/8+5β²/36+3β³/256+89β⁴/14400+…`, matching report.

**Numerical adjudication (`NUMERICAL`, float Bessel series `M=160` modes):**

| `β` | `D₁` correct | `D₂` correct | `D₃` correct | report `D₃` (wrong formula) |
|---:|---:|---:|---:|---:|
| 0.5 | 0.505051 | 9.37044×10⁻⁴ | 2.71615×10⁻⁸ | 0.0149693 |
| 1 | 0.99904 | 0.0133013 | 1.06442×10⁻⁵ | - |
| 2 | 1.86036 | 0.139592 | 2.14534×10⁻³ | - |
| 4 | 3.00304 | 0.733498 | 0.0917447 | 0.699886 |
| 32 | 6.41969 | 4.19120 | 2.84793 | 4.27278 |

The correct table matches report row-by-row (max relative diff `3.0×10⁻⁶`, limited by its printed rounding). Thresholds: correct `D₃=2/137` at `β≈2.7251056` (report: `2.72510560`); the erroneous report formula gives `β≈1.1275000` (reproducing its printed `1.12750`), so report's `D_n` table/thresholds are an artifact of the missing `(m+1)^{-n²}` factors. `D_n≥0` and RG covariance `D_n(b⁴)=D_{2n}(b)` survive under the correct formula (`PROVED` algebra; numeric check β=0.3,1,3, n=2,3). At `β=0.5,n=2` the undressed exact sum is `1.132683864`, matching report and report MC `1.13235±0.00042`; the erroneous formula gives `1.136664369`, outside the MC error bar. Large-`β` slope `1.5 logβ+O_n(1)` is shared by both formulas and does not discriminate them.

**Action:** public/reference text should adopt report/062/064/067; retire the report 2D tables/thresholds; close report §4 item 1 as resolved (not unresolved).

---

## 2. Adjudication 2 - report item 6 factor-1024 flag (`COUNTEREXAMPLE` to flag)

report defines `r₁(β)=I₂(β)/I₁(β)` and prints `6r₁^{10}+O(β^{12})=3β^{10}/524288`. Exact formal series (`testbeds.py` D2, `Fraction` through `β²³`) give:
- `r₁=β/4-β³/96+β⁵/1536+…` (leading coefficient `1/4`, since `I₂~β²/8`, `I₁~β/2`);
- `6 r₁^{10}` has `β¹⁰` coefficient `6·(1/4)^{10}=6/2^{20}=3/524288`, exactly as printed.

report §4 item 6 used `r₁~β/2` (the leading term of `I₁`, not `I₂/I₁`), producing a spurious `3β¹⁰/512` and claiming a factor-1024 discrepancy. There is **no** discrepancy in report's coefficient; only the report flag is erroneous (`checks.py`/log D2). The qualitative adjacent-pair kill is unaffected either way.

---

## 3. Testbed replication details

### 3.1 1D Ising (`PROVED` exact Fractions)
- `Z_per(M,t)=2^M(1+t^M)`, `Z_open=2^M` verified by brute force `M=4,6,8`, rational `t∈{1/10,1/3}`; periodic correlations `⟨σ₀σ_k⟩=(t^k+t^{M-k})/(1+t^M)` exact (`M=6`, 4 lags).
- Exact decimation of even/odd sublattice: summing out odd spins gives `2^L∏_y(1+t²σ_{2y}σ_{2y+2})`, i.e. exact 1D Ising law with `t'=t²`; verified by comparing all marginal weights `L=3,4,5`.
- Coarse block-product law `μᶜ(c)=∏_y(1+tc_y)(1+t^L F(c))/[2^L(1+t^{2L})]` (report Lemma 4.1) verified exactly against fine-link marginal enumeration `M=6,8`.
- Independent brute-force conditional-expectation computation of `T₁` (fine segment conditional on exterior) and `T₂(k)` (coarse blocks `T` conditional on complement) matches report (4.2)-(4.3) exactly for `M=8`, `n=1,2`, `t=1/10,3/10`; `⟨F,SF⟩/L=2T₁−T₂(n)−T₂(n+1)` is positive in all 8 cases. `q_n(t)` sum-of-squares identity and positivity hold 30/30; `⟨F,SF⟩/L→q₁/2·2 = q₁` table confirms `q_1(t=0.1)=0.01009602…` (finite-`L` values 0.00989605, 0.01009402, 0.01009600, …; above `q_n/2=0.005048` for all `L≥2`).
- Scope: 1D Ising proves failure of uniform-in-`L` `(BL)` at fixed `n'` while `(X_avg)` holds; it does **not** refute 4D Wilson `(H2)/(BL)/(X_avg)`.

### 3.2 2D Z2 lattice gauge (`PROVED` exact link enumeration + analytic formula)
For `L=2` (8 links, 256 configurations; polynomial in `t=tanhβ`):
- `Z(t)=256(1+t^4)=2^{2L²}(1+t^{L²})` (exact polynomial).
- For every subset `S` of the 4 plaquettes, `Σ_links (∏_{p∈S}σ_p)∏_p(1+tσ_p)` equals `256(t^{|S|}+t^{4−|S|})`, so `⟨∏_{p∈S}σ_p⟩=(t^{|S|}+t^{4−|S|})/(1+t^4)`; in particular `⟨σ_p⟩=(t+t³)/(1+t⁴)`, `⟨σ_pσ_q⟩=2t²/(1+t⁴)` (note complement duality).
- Wrapping Wilson loops (horizontal/vertical) have identically zero numerator polynomial: `⟨W_wrap⟩≡0` at every `β` (1-form symmetry; exact); contractible area law `→t^A` as `L→∞`.
- Scope warning: `Z` analytic in `t∈(0,1)`, so **2D Z2 gauge has no finite-β transition** (dual to 1D Ising); it cannot serve as evidence for/against 4D coherence `R_coh~n'^3` or phase structure.

### 3.3 Gaussian product/massive (`PROVED` exact Fraction polynomials)
- Product-Gaussian shell `φ₀,φ₁~N(0,1)`, `c=(φ₀+φ₁)/√2`, `d=(φ₁−φ₀)/√2`, `g(c)=c²−1`: exact Gaussian-polynomial norms `‖w_+‖²=‖w_-‖²=3/8`, `‖w_++w_-‖²=1/2`; hence `‖Σ_x w_x‖²=n'^6/2`, `D_coh=3n'^3/4`, `R_coh=(2/3)n'^3`; `A(g)=2+1/n'`, weighted quotient `n'/(4n'+2)`, `κ=1/(4n'^2+2n')`. Exact for `n'=2,4,6,8,12`.
- Even Hermite modes `g=He_m(c)`: `‖w_++w_-‖²/m!=K_m=(2^{m−1}−1)/2^{2m−2}` exact for `m=2,4,6,8`: `1/4, 7/64, 31/1024, 127/16384` (values `1/2,21/8,1395/64,40005/128` for squared sums). Odd modes/other channels not claimed.
- Gaussian SDPI: for `C=Σ_{i=1}^{n'}X_i~N(0,n')` and channel `C→C+N(0,1)`, `η=n'/(n'+1)`, `ε=1/(n'+1)`; conditional expectation onto block sum has `ρ²=1/n'`; full `L²` sharp deficit `ε=1/(n'+1)` (OU Hermite mode `m` contracts by `ρ^{2m}`, maximum at `m=1`). Checked `n'=1..12`. report universal bound `2/(n'+1)` is non-sharp at `n'=1` (attained value `1/2`).
- Scope: exact counterexample to raw `R_coh≤C n'^2` within product Gaussian; positive testbed for weighted `n'^6 A` and M2 `κ≤1/(4n'^2)`; non-gauge scalar, not 4D Wilson.

### 3.4 Finite groups and SU(2) single plaquette (`PROVED` formal series; `NUMERICAL` threshold)
- `Z_2`: Fourier `c₁=sinhβ=Σ_{l odd}I_l`, `⟨χ₁⟩=tanhβ=c₁/coshβ`; `Z_3`: `c₁=(e^β−e^{−β/2})/3=Σ_{l≡1(3)}I_l`; `Z_4`: `c₁=(e^β−e^{−β})/4=Σ_{l≡1(4)}I_l`; all exact through `β¹³` against Bessel residue series.
- `S_3`: character orthogonality exact; commutator distribution `18` identity + `18` 3-cycles (out of 36 pairs; no transpositions), average character `1/d_ρ` (`1,1,1/2`); class weight `w(g)=2^{χ_std(g)}` gives `n=1` torus expectation `Σ_ρ a_ρ/d_ρ=9/4` matching direct commutator sum.
- SU(2): `W₁(r)=r₁(r₁−r₃)−3/2 r₂(1−r₂)=0` through `β²³`; rung-1 `r⁴` gives `W₁=19/1769472 β⁸−7/1769472 β¹⁰+373/424673280 β¹²`; fixed `N=1` truncated density positivity fails above `β_c≈2.446918` (`2I₂/I₁=1`, bisection `NUMERICAL`). Finite-group Z_q full character span has only `q` terms and is positive by construction for every `β`: fixed-cutoff UV positivity failure is a compact-group phenomenon, not a finite-group one.

---

## 4. Toy scope vs actual 4D SU(2) Wilson (separation table)

| Testbed result | Exact/`PROVED`? | What it establishes | What it does **not** establish for 4D SU(2) Wilson |
|---|---|---|---|
| 1D Ising `‖S‖∝L`, `q_n>0`; exact `T₁,T₂`; `(X_avg)` `L`-uniform | `PROVED` finite/asymptotic | Uniform `(BL)` can fail in a local Gibbs model while `(X_avg)` holds; verifies report/172 algebra | No 4D Wilson `(H2)`, `(BL)`, `p=1 (X_avg)`, or coherence estimate; minimal-torus BL still equivalent up to constants |
| 2D Z2 gauge exact torus weight, area law, `⟨W_wrap⟩=0`, no transition | `PROVED` | Solvable gauge testbed; complement duality; 2D always confined | Cannot see the 4D `n'^3` flat-face coherence growth (`R_coh=4` in 2D tubes per report) |
| Product Gaussian `R_coh=(2/3)n'^3`, `K_m`, `ε_SDPI=1/(n'+1)` | `PROVED` exact Fractions | Raw `R_coh≤C n'^2` fails in a non-gauge model; weighted `n'^6A`/M2 survives this model; sharp Gaussian SDPI | Non-gauge; does not prove all-`g`/all-order Wilson `R_coh≤C n'^3`, fibre margin `α_D`, or `(W)` equivalence |
| Finite groups Z_q/S₃, SU(2) single plaquette `W₁`, `r⁴` violation, N=1 threshold | `PROVED` series / `NUMERICAL` threshold | Wilson-specific Bessel recurrence separates compact SU(2) from finite-group/Villain laws; finite-group positivity has finite character span | Single-plaquette/character-germ facts do not control 4D blocked multi-plaquette/intermediate tower laws |
| 2D SU(2) torus `Z_n=Σ(a_m/(m+1))^{n²}`, `D_n` divergence | `PROVED` loop count + `NUMERICAL` table | Adjudicates report vs report; exact 2D Wilson testbed violates uniform-in-`β` `D` bound | 2D toy only; no 4D `(CF)`/`(UCA*)`, no 4D defect or mass-gap estimate |

---

## 5. Reconciliation actions and open items

1. **Resolved:** report §4 item 1 (2D SU(2) torus): adopt report/062/064/067 formula; report is erroneous; use threshold `β≈2.7251056` for `D₃=2/137`; report MC agrees with correct formula. (This slot has no shared-file edit rights; integrator should apply.)
2. **Resolved:** report §4 item 6 (factor-1024 flag): report `3β¹⁰/524288` is correct under its stated `r₁=I₂/I₁`; remove the false factor-1024 flag.
3. **Confirmed independently:** report/172 1D Ising formulas (4.1)-(4.4), `q_n` positivity/limit; report product-Gaussian constants and `K_m`; report `W₁`/rung-1 series.
4. **Minor note:** report universal `2/(n'+1)` bound is not sharp at `n'=1`; product Gaussian attains `1/2`. Not an error, only non-sharpness.
5. **OPEN (unchanged, actual 4D SU(2) Wilson):** *every* 4D Wilson target - `E`, `(H1)`, `(H2)`, `(BL)`, `p=1 (X_avg)`, `(B_tun)`, `(X_avg)`, `r`-weighted coherence, and the Clay mass gap. Testbeds here neither prove nor refute any of them.

**Credits:** internal report, report, earlier working reports, report/056/058/062/064/067/089/116/146/164/172/320/291 reports (quoted only; no external files copied). report survey consulted for scope; no external claim used as a math input here.

## 6. Files
- `the working archive` (this report)
- `the working archive` (pure stdlib; `python3 the working archive` → 74 PASS / 0 FAIL)
- `the working archive`

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
