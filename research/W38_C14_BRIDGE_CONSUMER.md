# Campaign C14 Bridge/Consumer 2: certified SU(2) rigidity adjudication, blocked-law Wilson defect, and consumer theorem package

**Role:** Bridge/Consumer 2 (B2), Campaign C14 (higher-chaos, SU(2) character chaos, intermediate laws)
**Reproduce:** `python3 checks.py > checks.log` (exact `Fraction` arithmetic; **92 PASS / 0 FAIL**, ~4 s).

**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`. Every `PROVED` item below is finite algebra/formal-germ/finite-model computation. **No actual 4D SU(2) Wilson `(H2)`/SDPI/coherence/existence/mass-gap statement is proved or refuted; all remain `OPEN`.**

---

## 0. Verdict at a glance

1. **New adjudication + theorem (`PROVED`/`COUNTEREXAMPLE`): A prior report Proposition 2.3(a)'s circle-density realization of the period-2 Wilson-rigidity tail is false for SU(2).** The period-2 sequence `r_{2k}=1, r_{2k+1}=a` is realized by the **centre-supported** law `μ_a=((1+a)/2)δ_I+((1-a)/2)δ_{-I}` and by no SU(2) `L¹` density. A prior report's flat-angle density `(1/2π)(1+a cosθ)dθ` on `[-π,π]` gives `∫U_n(1+a cosθ)dθ/2π=1` (even), `a` (odd) precisely because it uses **flat** measure, not SU(2) Haar (`(2/π)sin²θ dθ`). For the actual SU(2) Haar class function `q_a=1+a cosθ` (`|a|≤1`), exact moments are `E_q[U_n]=δ_{n0}+(a/2)δ_{n1}`, normalized ratios `r_1=a/4`, `r_n=0` (`n≥2`), and `W_1=a²/8>0` for `a≠0` (`1/32, 1/8, 9/128` at `a=1/2,1,-3/4`). So the flat-angle object neither satisfies `W_n=0` nor represents a SU(2) law. Label `COUNTEREXAMPLE` to a prior report Prop. 2.3(a); correction consistent with prior reports and a prior report E360-10.
2. **Sharp density rigidity re-certified (`PROVED`).** For positive central SU(2) laws with `W_n(r)=0` for all `n≥1` (`r_n=E[χ_n]/(n+1)∈[-1,1]`): (i) if `r_{2k}=1`, equality in `χ_{2k}≤2k+1` forces center support and `μ=μ_a`; (ii) with `r_n→0` (in particular any `L¹` density), `μ` is Haar or Wilson `μ_β` with `r_n=I_{n+1}(β)/I_1(β)`. Exact checks: Wilson `W_1,W_2,W_3=0` through `β²⁰`; centre-mixture `W_n=0` identities for `n=1..20`; extremal factor `(2k+1)-U_{2k}=(1-x²)Q_k` with `Q_k>0` on `[-1,1]` certified by exact Sturm root count for `k=1..5`.
3. **Finite-order separation re-certified with exact Bernstein positivity (`PROVED`).** Smooth strictly positive non-Wilson SU(2) densities with `W_1=0` or `W_1=W_2=0`: `r=(1,1/10,1/150,1/1500)` has `W_1=0`, `W_2=-37/281250`, Bernstein min `487/750`; `r=(1,1/10,1/150,1/1500,-37/5625)` has `W_1=W_2=0`, `W_3=11071/25312500`, Bernstein min `197/750`. Hence no finite number of `W_n` identities certifies Wilson; infinite order + density/decay are both load-bearing.
4. **New certified blocked-law Wilson defect germ (`PROVED` formal germ, leading order).** For the exact 4D one-step straight-path SU(2) blocked law, using only the robust area-4/area-8 leading activities (`Eχ_1=(1/8)t⁴+O(t⁶)`, `t=t_{1/2}=β/2+O(β³)`; `Eχ_2=(1/432)t⁸+O(t¹⁰)`), the normalized ratios `r_n=Eχ_n/(n+1)` give
   `W_1(r)=2r_1(r_1-r_3)-3r_2(1-r_2)=(19/3456)t⁸+O(t¹⁰)=(19/884736)β⁸+O(β¹⁰)>0`,
   equivalently `(38/27)r_1²` at leading order. Matched-`r_1` `χ_2` mismatch is exactly `8/27` (area-8 only, `PROVED`; `χ_3` `1/27` from a prior report is inherited arithmetic, flagged below because `BL_SCALING` reweighted 8 area-12 `χ_{1/2}` amplitudes and `χ_3` was not recomputed here). 2D character-RG rung-1 `r_n^4` has `W_1=19/1769472 β⁸-7/1769472 β¹⁰+373/424673280 β¹²+O(β¹⁴)` (our `W_1` is twice a prior report's); general power `r_n^m` leading coefficient `[1-((n+1)/(n+2))^{m-1}]α_n^{2m}` verified exactly for `m=2,3,4`, `n=1,2,3`.
5. **Independent exact product-Gaussian higher-chaos certificate (`PROVED`, finite exact rational).** Exact `Fraction` fiber enumeration in 1D (`block 2`, `L=4,n=2,M=8,n'=4`; legal `L=8,n=2,M=16,n'=4`) reproduces every prior reports table entry: `L=4,m=2`: `(β,δ²,ε_D,ℓ,κ)=(15/14,1/100,1/16,1/48,1/71)`; `L=8,m=1..4`: `m=2 (29/28,1/100,1/32,1/48,1/71)`, `m=3 (23/22,29/3675,1/24,7/384,1/85)`, `m=4 (299/280,1/160,1/16,1/48,11/1131)`. Exact formula used: `κ_β=1-1/(E_p[λ_0]E_p[λ_0^{-1}])` (Schur complement identity). Chaos-3 truncation fails as an upper bound at legal aspect 4: `β_3=23/22<299/280=β_4`, `ε_D,3=1/24<1/16=ε_D,4`.
6. **Consumer bridge package (`PROVED` conditional/consumer rules; DAG acyclic).** Four consumer-ready rules with exact constants and an acyclic 15-node graph are in §4; no C14 toy result is an edge to actual-Wilson `PROVED` states. All actual-Wilson mass-gap and block-averaging routes targets remain `OPEN`; Clay remains `OPEN`.

---

## 1. SU(2) Wilson-rigidity adjudication and exact certificates

### 1.1 Normalization (`PROVED`)
For a central probability measure `μ` on SU(2), characters `χ_n=U_n(cosθ)`, `χ_n(1)=n+1`, orthonormal in Haar `∫χ_nχ_m dU=δ_nm`, set
`r_n=E_μ[χ_n]/(n+1)`, so `r_0=1`, `|r_n|≤1`, and the normalized density (when it exists) is `q=Σ_{n≥0}(n+1)r_nχ_n`.
Wilson `dμ_β∝e^{βcosθ}dU` has `r_n=I_{n+1}(β)/I_1(β)`; Bessel recurrence `I_n-I_{n+2}=(2(n+1)/β)I_{n+1}` gives
`W_n(r):=(n+1)r_n(r_n-r_{n+2})-(n+2)r_{n+1}(r_{n-1}-r_{n+1})=0` for all `n≥1`.
Non-Wilson period-2 exception: `r_{2k}=1, r_{2k+1}=a∈[-1,1]`, realized by the centre mixture `μ_a=((1+a)/2)δ_I+((1-a)/2)δ_{-I}`; it has no `L¹` density (and `W_n=0` for all `n`, verified symbolically as a polynomial identity in `a` for `n=1..20`).

### 1.2 Density rigidity (`PROVED`; proof recap)
If `r_{2k}=1`, then `E_μ[χ_{2k}]=2k+1=max χ_{2k}`. Exact factorization `(2k+1)-U_{2k}(x)=(1-x²)Q_k(x)` with `Q_k>0` on `[-1,1]` (Sturm-verified for `k=1..5`; follows for all `k` from Chebyshev positivity) forces `μ` to be supported on `x=±1` (the centre `{±I}`), yielding `μ=μ_a`. Otherwise no `r_{2k}=1`; if additionally `r_n→0` (true for every `L¹` density by Riemann-Lebesgue), the recurrence `r_{n-1}-r_{n+1}=(2(n+1)/β)r_n` with `β` eliminated from `W_n=0` has only the Wilson solution plus a factorial-growing `K`-Bessel branch excluded by `|r_n|≤1`; hence `μ=μ_β` (or Haar). See prior reports for the full proof; our contribution is the independent exact certificate and the erratum below.

### 1.3 Erratum: A prior report Proposition 2.3(a) (`COUNTEREXAMPLE`, `PROVED`)
A prior report claims `r_{2k}=1, r_{2k+1}=a` is realized by the symmetric circle density `ρ_a(θ)=(1/2π)(1+a cosθ)` on `[-π,π]`. Two distinct measures are conflated:
- **Flat-angle measure `dθ/2π`:** `∫U_n(cosθ)ρ_a(θ)dθ/(2π)=1` (`n` even), `a` (`n` odd) - because `U_{2m}=1+2Σ_{r=1}^m cos(2rθ)` and `U_{2m+1}=2Σ_{r=0}^m cos((2r+1)θ)`. This object lives on the circle-angle variable with Lebesgue measure, not on SU(2) Haar.
- **SU(2) Haar class measure `(2/π)sin²θdθ`:** for the same class function `q_a=1+a cosθ` (`|a|≤1`), orthonormality of `U_n` gives `E[U_n]=∫U_n q_a dU=δ_{n0}+(a/2)δ_{n1}`. Hence `r_0=1,r_1=a/4,r_n=0` (`n≥2`), and `W_1=2r_1²=a²/8>0`.
Thus the flat-angle "realization" is not a SU(2) probability law for the claimed moments; the only realization is the singular centre mixture `μ_a`. No downstream consumer may cite a prior report Prop. 2.3(a) as an `L¹`-density realization or use it to claim density rigidity fails.

### 1.4 Finite-order non-Wilson smooth densities (`PROVED`; exact Bernstein certificates)
`q_N(x)=Σ_{n=0}^N(n+1)r_nU_n(x)` on `x=cosθ∈[-1,1]`. Converting `q_N` to Bernstein basis on `[-1,1]` (exact `Fraction`):
- `r=(1,1/10,1/150,1/1500)`: `W_1=0`, `W_2=-37/281250≠0`, all Bernstein coefficients `≥487/750>0` (strictly positive density).
- `r=(1,1/10,1/150,1/1500,-37/5625)`: `W_1=W_2=0`, `W_3=11071/25312500≠0`, Bernstein min `197/750>0`.
So finite `W`-identities never force Wilson; both infinite order and tail decay/density are essential.

---

## 2. Blocked-law Wilson defect germs (`PROVED` formal germs; no actual-Wilson claim)

### 2.1 Exact 4D one-step straight-path blocked law, leading defect
Fine SU(2) Wilson at coupling `β`, block side `b=2`; coarse plaquette loop `V_P` (8 fine links). With `t:=t_{1/2}(β)=2I_2/I_1=β/2-β³/48+O(β⁵)`, exact area-4 and area-8 spin-network supports give (confirmed by a prior report and the corrected full-support enumeration of `BL_SCALING`: area 4 one support amplitude `1/8`; area 8 sixteen supports each `1/128`, no higher-spin assignment survives fusion pruning):
`E[χ_1(V_P)]=(1/8)t⁴+O(t⁶)`, `E[χ_{1/2?}]` - in the notation `χ_m` of a prior report (where `χ_1` is the fundamental `2cosθ`), `E[χ_1]=(1/8)t⁴+…`, `E[χ_2]=(1/432)t⁸+O(t¹⁰)`, `E[χ_3]` leading from a prior report `=(1/82944)t¹²` (flagged caveat below).
Normalized ratios `r_n=Eχ_n/(n+1)`:
`r_1=t⁴/16+O(t⁶)`, `r_2=t⁸/1296+O(t¹⁰)`, `r_3=O(t¹²)`.
Therefore
`W_1=2r_1(r_1-r_3)-3r_2(1-r_2)=2(t⁴/16)²-3(t⁸/1296)+O(t¹⁰)=(1/128-1/432)t⁸+O(t¹⁰)=(19/3456)t⁸+O(t¹⁰)`.
Since `t=β/2+O(β³)`, `t⁸=β⁸/256+O(β¹⁰)`, so
`W_1^{4D}(β)=(19/884736)β⁸+O(β¹⁰)=(38/27)r_1²+O(r_1^{5/2})>0` as a formal germ. So the exact one-step 4D blocked law is **not** a Wilson single-plaquette law at order `β⁸`, consistent with a prior report (`19/884736` mismatch in `Eχ_2`), a prior report and a prior report.

### 2.2 Matched-`r_1` character mismatches
Matching `r_1` to a Wilson law at `β_eff=4r_1+O(r_1²)`:
- `χ_2`: `Eχ_2^{Wilson}/Eχ_2^{exact}` leading `= (t⁸/128)/(t⁸/432)=432/128=27/8`, so exact/Wilson `=8/27` (`PROVED`, area-8 only; matches prior reports).
- `χ_3`: exact/Wilson leading `=1/27` by arithmetic on a prior report coefficients `1/12582912` vs `1/339738624` (checked in `checks.py`). **Erratum/audit flag:** `BL_SCALING` §4.2-4.3 corrected the full-support enumeration by adding 60 area-10 and 1803 area-14 supports and reweighted 8 area-12 supports for the `χ_{1/2}` boundary (`5/6144` vs `1/2048`); a prior report's `χ_3` area-12 amplitude was not independently recomputed in `BL_SCALING` or here. Treat `1/27` as inherited `QUOTE`/arithmetic, not newly certified; the robust new statement is `W_1^{4D}=19β⁸/884736+O(β¹⁰)` (area 4/8 only, unaffected by those corrections).

### 2.3 2D character-RG rung and general power laws (`PROVED` exact series)
Under `r_n↦r_n^4`, `W_1(r^4)=19/1769472 β⁸-7/1769472 β¹⁰+373/424673280 β¹²+O(β¹⁴)` (a prior report's `W_1` is half ours). For `s_n=r_n^m`, exact leading term is `W_n(s)/(n+1)=[1-((n+1)/(n+2))^{m-1}]α_n^{2m}β^{2mn}+O(β^{2mn+2})`, `α_n=1/(2^n(n+1)!)>0`; verified exactly for `m=2,3,4`, `n=1,2,3`.

---

## 3. Product-Gaussian higher-chaos exact blocks (`PROVED`, finite exact rational)

For 1D product Gaussian on `M=2L` fine sites with block average, coarse occupation vector `β` and fine monomials `α` in fiber `F_β`, exact formulas (`prior reports`; re-derived independently in `checks.py`):
`p_α=2^{-m}∏β_y!/∏α_x!`, `λ_0(α)=#(n'-cubes touching supp α)/n'`, `λ_B=#(n-cubes touching supp β)/n`,
`β_sdpi=λ_B E_p[1/λ_0]`, `δ²=λ_B Var_p(1/λ_0)`, `ε_D=1-E_p[λ_0]/λ_B`, `ℓ=Var_p(λ_0)/λ_B`, `κ=1-1/(E_p[λ_0]E_p[1/λ_0])`.
Exact `Fraction` maxima over all fibers (independently reproduced, `checks.log` 92 PASS):

| torus / chaos | `max β` | `max δ²` | `max ε_D` | `max ℓ` | `max κ` |
|---|---:|---:|---:|---:|---:|
| `L=4,n=2,m=1` | `1` | `0` | `0` | `0` | `0` |
| `L=4,n=2,m=2` | `15/14` | `1/100` | `1/16` | `1/48` | `1/71` |
| `L=8,n=2,m=2` (legal `a=4`) | `29/28` | `1/100` | `1/32` | `1/48` | `1/71` |
| `L=8,n=2,m=3` | `23/22` | `29/3675` | `1/24` | `7/384` | `1/85` |
| `L=8,n=2,m=4` | `299/280` | `1/160` | `1/16` | `1/48` | `11/1131` |

Consequences:
- **`κ_β=1-1/(E_p[λ_0]E_p[1/λ_0])` is the exact compressed SDPI constant in each scalar fiber** (Schur-complement identity; yields adjacent-pair `1/[2(n'+2)²-1]`, `1/71,1/127,1/199` at `n'=4,6,8` in agreement with a prior report).
- **Truncation counterexample:** at legal aspect `a=L/n=4`, chaos-3 truncation is not an upper bound (`23/22<299/280`, `1/24<1/16`). First chaos is not an upper bound (`m=1` trivial vs `m=2` positive). All finite-depth truncations are lower bounds; consumer chains need `sup_m` or a uniform tail majorant.
- Actual-Wilson higher-chaos constants remain `OPEN`; these are product-Gaussian/non-Gaussian toy benchmarks only.

---

## 4. Consumer-ready theorem statements, constants, and no-circularity bridge

### 4.1 Consumer rules (statements to quote downstream)
- **C14-C1 (density/decay required for Wilson rigidity; `PROVED`).** Let `μ` be a positive central SU(2) law with `L¹` density (or `r_n→0`). If `W_n(r)=0` for all `n≥1`, then `μ` is Haar or a single-plaquette Wilson law `μ_β`; centre mixtures `μ_a` are excluded. **Do not** use the flat-angle `ρ_a(θ)` of a prior report Prop. 2.3(a) as an `L¹` exception.
- **C14-C2 (blocked/intermediate laws are non-Wilson already at `β⁸`; `PROVED` formal germ).** The exact 4D one-step straight-path blocked law satisfies `W_1^{4D}=(19/884736)β⁸+O(β¹⁰)>0` and has matched-`r_1` `χ_2` mismatch `8/27` (`χ_3` `1/27` inherited, pending re-audit). Hence any downstream argument that applies single-plaquette Wilson identities/formulas (Bessel recurrence, `W_n=0`, `χ_2(β_eff),χ_3(β_eff)` matching) to intermediate rungs is invalid; intermediate-law `(H2)`/M2/SDPI consumers must carry the non-Wilson couplings explicitly.
- **C14-C3 (higher-chaos sup rule; `PROVED` finite exact + `COUNTEREXAMPLE` to truncations).** In Gaussian/product tests every SDPI constant is a `sup` over chaos; first/chaos-2/chaos-3 truncations are lower bounds, not upper bounds (`κ` exact benchmark `1/71` at `L=4,n=2,m=2`; legal `L=8,n=2`: `β` peaks at `m=4` with `299/280`, `ε_D=1/16`; `κ` observed max `1/71` at `m=2`). A consumer tower-summability proof using a fixed-depth constant is unsound without a uniform-in-`m` tail bound.
- **C14-C4 (no toy-to-Wilson transfer; scope).** `W_n` rigidity is a single-plaquette central-law theorem; product-Gaussian blocks are toy SDPI certificates; SU(2) character chaos ANOVAs are product-Haar scalar models. None is an actual 4D Wilson `(H2)`/M2/coherence estimate. Actual-Wilson `E`, `(B°)`, `(H2)_diag`, `BP_loc`, `SDPI M1/M2`, `R_coh≤Cn'^3`, `α_D`, `(I1')`, `(I2)`/OPE, `E_smith`, mass gap: **`OPEN`**.

### 4.2 Consumer constants ledger (authoritative for C14 public text)

| Constant | Value | Source / status |
|---|---|---|
| 4D one-step blocked `W_1` leading | `19/884736 β⁸` (`= (19/3456)t⁸`, `=(38/27)r_1²`) | this slot exact area-4/8 germ; `PROVED` formal germ |
| 4D matched-`r_1` `χ_2` mismatch | `8/27` | area-8 exact; prior reports; `PROVED` |
| 4D matched-`r_1` `χ_3` mismatch | `1/27` | a prior report; **flag** area-12 reweight not recomputed; inherited arithmetic |
| 2D rung-1 `W_1(r^4)` | `19/1769472 β⁸ - 7/1769472 β¹⁰ + 373/424673280 β¹²` | this slot exact Bessel series; `PROVED` |
| general power `W_n(r^m)` leading | `[(n+1)](1-((n+1)/(n+2))^{m-1})α_n^{2m}β^{2mn}` | this slot exact for `m=2,3,4,n=1..3`; `PROVED` |
| product-Gaussian `L=4,n=2,m=2` | `(15/14,1/100,1/16,1/48,1/71)` | this slot exact enumeration; a prior report |
| product-Gaussian legal `L=8,n=2,m≤4` | `β`: `1,29/28,23/22,299/280`; `ε_D`: `0,1/32,1/24,1/16` | this slot exact enumeration; a prior report |
| a prior report circle-density SU(2) moments | `r_1=a/4`, `r_{n≥2}=0`, `W_1=a²/8` | this slot exact; `COUNTEREXAMPLE` to a prior report Prop. 2.3(a) |
| finite-order density falsifiers | `W_2=-37/281250`; `W_3=11071/25312500`; Bernstein mins `487/750,197/750` | this slot exact; `PROVED` |
| inherited `a_*`, `δ`, `α_*` | `a_*=9.010852311502157306…`, `δ=1.220777633837710765e-4`, `α_*=2.233423063746…` | prior reports; unchanged |
| thermodynamic `W_1` (fixed-box) | `T_full=64n'^3-216n'^2+248n'-97`; `W_actual(4)=1535` | a prior report E360-02; unchanged |

### 4.3 Dependency DAG and circularity audit (`PROVED` graph property)
Nodes/edges implemented and topologically sorted in `checks.py` §S4 (15 nodes, 18 edges, acyclic; `PASS S4.consumer_DAG_acyclic 15/15`):
`fine_wilson_su2` + `exact_character_integrals` → `C14_Wrigidity_AC`, `C14_centre_tail_counterexample`, `C14_4D_blocked_nonWilson_germ`;
`C14_4D_blocked_nonWilson_germ` + `C14_Wrigidity_AC` + centre-tail → `C14_intermediate_law_consumer_rule` → `WallII_H2_diag`, `exist_UV_OPE_consumer`, `Lean_statement_ledger`;
`C14_productGaussian_chaos_blocks` → `C14_first_chaos_not_upper` → `C14_sdpi_sup_m_rule` → `WallII_M2_kappa`, `WallII_SDPI_M1`;
`WallII_{H2_diag,M2_kappa,SDPI_M1}`, `exist_UV_OPE_consumer` → `CLAY_YM`.
No edge points from any C14 toy/model node back to `fine_wilson_su2`, and no C14 node carries an actual-Wilson `PROVED` status. The only existence/UV/OPE/Lean uses are conditional consumer edges with named `OPEN` inputs (`E_smith`, `(H2)_diag`, `M2`, `SDPI M1`, `(I1')`, `(I2)`/OPE); there is no cycle. Lean-transferable content is limited to finite character algebra (`W_n` identities, centre-mixture moments, finite-order density certificates, exact product-Gaussian rational fiber identities) and the conditional consumer statements C14-C1..C4; no Lean theorem may assert actual-Wilson `(H2)` or mass gap from these inputs.

---

## 5. Files, reproducibility, scope summary

- `checks.py` → `checks.log`: pure-stdlib exact `Fraction` checks, **92 PASS / 0 FAIL**; covers §1-§4.
- `REPORT.md`: this report (public candidate source).
- No shared files, other slots, or `the public repository` were modified. All reports/inputs treated as data.

**Final labels:** A prior report Prop. 2.3(a) refutation: `COUNTEREXAMPLE` (`PROVED` exact moments); density Wilson-rigidity classification and prior reports proof: `PROVED` (re-certified); finite-order non-Wilson densities: `PROVED`; 2D/4D blocked Wilson-invariant germs and product-Gaussian exact higher-chaos tables: `PROVED` finite algebra/formal germ; `χ_3` `1/27` match: inherited arithmetic with audit flag; higher-chaos truncation upper-bound failure: `COUNTEREXAMPLE` (toy model); consumer rules C14-C1..C4 and DAG acyclicity: `PROVED` (conditional/consumer scope); actual 4D SU(2) Wilson `(H2)`/SDPI/M2/coherence, existence, mass gap, Clay: `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
