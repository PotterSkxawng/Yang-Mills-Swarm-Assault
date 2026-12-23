# report - Consumer-chain audit: H2 / SDPI / coherence / Gram / cross-leakage

**Slot:** report (Consumer-chain check H2/SDPI) · **Snapshot:** 2026-12-23 (IST)

---

## 0. Verdict at a glance

1. **Actual 4D SU(2) Wilson: all load-bearing inputs of the H2/SDPI consumer chain remain `OPEN`; no top-tier/a candidate result/Clay claim.** The chain from coherence/fibre/Gram/cross-leakage to `BP_loc`/`H2`/`X_avg` is algebraically consistent and acyclic once the two standard finite-size threshold corrections in §2 are applied. No unconditional actual-Wilson `(H2)` or continuum gap is obtained.
2. **End-to-end chain audited and constants re-derived exactly (344 assertions).** New exact checks cover: block `α_SDPI` vs fibre `α_D`, Schur/Gram identities, `κ`/`W` sandwich, S1/S2 witnesses, report sharpened cross bound, all finite-n closure constants, product-Gaussian/Wilson `V_2`/RP-Gaussian testbeds, dyadic/√n/polynomial summability, Cor. 102/Theorem A′ gap constants, base-in-cube `C_sec` and offset counts.
3. **New algebraic clarification - "two α's" (`PROVED`).** The SDPI exact contraction `α_SDPI=1/λ_min(D-C^*A^{-1}C)` and the fibre margin `α_D=1/λ_min(D)` are distinct with
   `α_D ≤ α_SDPI ≤ α_D/(1-κ)`.
   A fibre margin `α_D≤(1-δ)C_A^0` does **not** imply the exact SDPI `C_A`-margin; equality/route-B success additionally needs `η=κ/(1-ρ)<1`, which implies `C_A^0>α_D/(1-κ)≥α_SDPI`. Exact separation example in §2.1.
4. **Two live finite-n threshold errata (`COUNTEREXAMPLE` to displayed claims).**
   - `SDPI_GRAM_CLOSE` Prop. 3, `GENERAL_G_H2`, `report/141/318/322` quote `n≥max(4,2K_1)`; the proof needs `n≥max(4,K_0+2K_1)` (or assumes `β≤2`). Counterexample `K_0=10,K_1=1,n=4` in §2.2.
   - `SCHUR_CAPACITY_H2` Cor. 2.3 and an earlier working report quote `K=K_1+K_2/δ+1` for `n≥2K_2/δ`; false at finite `n`. Sharp condition is `n≥K K_2/δ`; repair `K=2(K_1+K_2/δ)` works for all `n≥2K_2/δ`. Counterexample `K_1=0,K_2=10,δ=1/2,n=40` in §2.3.
5. **Live report errata alerts (for integrator/referee).**
   - an earlier working report item 5 still states Wilson `V_2` weighted quotient `→1/16`; correct is `→1/64` (`A_0→1`; earlier working reports/report). `1/16` is the stale factor-4 report error.
   - an earlier working report headline "full-space product-Gaussian solved" is stronger than its own item 3 (`PROOF SKETCH WITH GAPS` for general multi-edge sector bookkeeping beyond chaos 2 and collinear two-edge monomials). Keep the weaker verified scope publicly.
   - an earlier working report §4.2 finite row `n^2ν^{(2)}_0=5/896` has a factor-4 slip: correct `n^2ν^{(2)}_0=5/3584`; `5/896` is `n'^2ν^{(2)}_0=C_W` (weighted quotient).
6. **Public submission:** see §7.

---

## 1. End-to-end dependency map (exact edges, typed quantifiers)

Notation: dyadic `n'=2n`, coarse side `n=n_{j-1}`; `Jg=g∘c`, `Q=E[·|c]`, `P=I-Q`; `T=L'=n'^{-4}Σ_x(I-P'_x)=[[A,C],[C^*,D]]` on `H_c⊕H_v`; `S=A-CD^{-1}C^*>0`; `w_x(g)=PP'_xJg`; `C^*g=-n'^{-4}Σ_xw_x(g)`; `D_coh(g)=Σ_x||w_x(g)||²`; `A(g)=<g,Ag>=E'_{n'}(g∘c)`. All identities below are `PROVED` Hilbert-space algebra; actual-Wilson validity of each analytic input is `OPEN` unless explicitly quoted strong coupling.

| Node | Statement / implication | Quantifier | Status |
|---|---|---|---|
| N0 | `α_SDPI=||T^{-1/2}PT^{-1/2}||=1/λ_min(D-C^*A^{-1}C)`, `α_D=1/λ_min(D)`, `α_D≤α_SDPI≤α_D/(1-κ)`, `κ=1-1/λ_max(A^{1/2}S_c^{-1}A^{1/2})` | all positive blocks `T` | `PROVED` (§2.1, checks A) |
| N1 | Sharp sandwich `W/τ≤κ≤α_D W≤α_SDPI W`, `W:=||A^{-1/2}CC^*A^{-1/2}||=sup||Σ_xw_x||²/(n'^8A)`, `τ=||D||≤c0`; `(W)_K:W≤K/n'^2 ⇔ ||Σ_xw_x||²≤K n'^6A` | all `g∈H_c` | `PROVED`; sharp S1/S2 checks A8, report/131/133 |
| N2 | Raw `R_coh≤C n'^2` dead; `R_coh≤C n'^3` is sharp exponent; product-Gaussian single-pair Hermite `R_coh(g_m)/n'^3=(1-2^{1-m})/(1-2^{-m})∈[2/3,1)`, full-space chaos≤2 + collinear monomials reach `1`; Wilson `V_2` `R_coh∼n'^3` | coarse mean-zero gauge-inv. `g`; testbed / leading Wilson channel | `COUNTEREXAMPLE` to `n'^2`; `n'^3` target actual Wilson `OPEN`; report/120/134 checks |
| N3 | `D_coh(g)≤n'^4A(g)`; `κ≤α_D R_coh/n'^4`. Hence `R_coh≤C n'^3` ⇒ `κ≤α_D C/n'=α_D C/(2n_{j-1})`; with fibre margin `α_D≤(1-δ)C_A^0`: report condition (c) with `K_2=C(1-δ)C_A^0/2` | all `g`; all tower steps | algebra `PROVED`; Wilson `R_coh`/`α_D` `OPEN` (checks A4,C6,C7) |
| N4 | Weighted `(W)_K` ⇒ `κ≤α_DK/n'^2=α_DK/(4n_{j-1}²)≤(α_DK/4)/n_{j-1}`; `(W)` and `M2` equivalent up to `(c0,α_D,τ)` | all `g`; `α_D≤α0` | algebra `PROVED`; actual Wilson `(W)` `OPEN` (report) |
| N5 | Cross bound `δ²:=||D^{-1}C^*S^{-1}B_c^{1/2}||² ≤ α_D β κ/(1-κ) ≤ α_D β0 κ/(1-κ)²`; Gram `C_B^min(C_A)≤β+δ²/(C_A-α_SDPI)` | all coarse/fine test functions; `B_c≥0` | `PROVED`; sharp scalar/RP-Gaussian equality (checks A5,A6,B4) |
| N6 | Fixed-margin Gram closure: `α_SDPI≤C_A^0-m`, `β0≤1+K0/n`, `κ≤K1/n` ⇒ `C_B≤1+K/n`, `K=K0+2K1+4C_A^0K1/m`, for `n≥max(4,K0+2K1)`; product `≤exp(2K/n0)` | fixed `m>0`; every tower step & intermediate law | `PROVED-CONDITIONAL`; threshold corrected §2.2 |
| N7 | Schur-capacity closure: `C_A^min=α_D≤(1-δ)C_A^0`, `β0≤1+K1/n`, `κ≤K2/n`, `n≥2K2/δ` ⇒ `C_B≤(1+K1/n)/(1-K2/(δn))≤1+K/n`; repair `K=2(K1+K2/δ)`; exact sharp threshold `n≥K K2/δ` | fixed `δ>0`; every tower step | `PROVED-CONDITIONAL`; constants corrected §2.3 |
| N8 | `(BL) + (BP_f)` ⇒ `(X_avg)` with `ε_X≤C_∂/(ϖ n')=B/n'`, `p=1`; `(BP_f)` valid for Wilson only in `|β_W|<64/357`, `n'≥4`, `ϖ=1-α_{n'}≥1-α_4`, with `α_m=c(18m-3)/((1-18c)m²)`, `c=|β_W|/4` | all coarse `F`; strong-coupling range; `(BL)` all `β_W` | implication `PROVED`; `(BL)` actual Wilson `OPEN`; p=2 false in RP Gaussian |
| N9 | `(X_avg)` p=1 + `(D)` `R≤160000 n'^4` + `(F)` `C_F≤1/ϖ` ⇒ `η≤E/√n'`, `E=400√(B/ϖ)`, `C_A≤C_F^0/(1-η)`, `C_B≤1+K/√n'`, `K=B+2E` (direct form) or `2B+2E` (cruder XAVG_RP form), for `n'≥max(4,K²)`; dyadic product `exp((2+√2)K/√n1)` with `n1=2n0`; direct `(LD)+(SC)`: `ε_X≤B_dir/n'`, `B_dir=C_L²q²C_sec/(1-ρ)`, `K=B_dir+800√(B_dir/ϖ)` | strong-coupling `|β_W|<64/357`, legal tori/towers | `PROVED-CONDITIONAL`; inputs `OPEN` (checks D1,D5,D6; report/201) |
| N10 | Tower split `(H2)_diag`: `(H1)` `BP(n0,ϖ0)` + for every `k,L,1≤j≤k` split `S(n_j,n_{j-1};C_{A,j},C_{B,j})` with `C_{A,j}≤C_A` and all suffix products `∏_{i=j}^k C_{B,i}≤Γ` (WLOG `C_B≥1`) ⇒ `BP(n_k,ϖ)`, `ϖ=min(ϖ0,1/C_A)/Γ` | diagonal tower, non-Wilson intermediate laws included | Cor. 102 `PROVED-CONDITIONAL`; inputs `OPEN` |
| N11 | `BP⇒BP_loc`; repaired Theorem A′/B2 consumes `BP` or `BP_loc` + Def.-44 diagonal limit + nontriviality `H≠CΩ` + uniform `Z_k`/AC regularity ⇒ continuum gap `m*=16ϖ/(625e²ℓ)`, improved `m_imp=ϖ/(16e²ℓ)` for `n_k→∞`, ratio `625/256` | canonical smeared/AC observables | `PROVED-CONDITIONAL`; separate inputs `OPEN` |
| N12 | Smith direct `E_Smith`: `D_N(h;ℓ0)≤2/137` | independent sufficient input | `OPEN`; distinct from `(H2)` |

**No circularity found.** The only forward arrows are N0→N1/N5/N6/N7, N2→N3/N4, N8→N9, all routes→N10→N11. Smith `E` (N12) is a parallel input, not equivalent to `(H2)`.

---

## 2. New / corrected exact results

### 2.1 The two α's: `PROVED`

Let `T=[[A,C],[C^*,D]]>0`. Then `α_SDPI:=||(T^{-1})_{vv}||=1/λ_min(D-C^*A^{-1}C)` and `α_D:=||D^{-1}||=1/λ_min(D)`. Since `0<D-C^*A^{-1}C≤D`, `α_D≤α_SDPI`. Writing `X=A^{-1/2}C D^{-1/2}`, `||X||²=κ`, gives `C^*A^{-1}C=D^{1/2}(X^*X)D^{1/2}≤κD`, hence `D-C^*A^{-1}C≥(1-κ)D` and
\[
\alpha_D\le\alpha_{\rm SDPI}\le\frac{\alpha_D}{1-\kappa}.
\]
Equality is attained in scalar blocks. **Separation (`PROVED`):** take scalar block `a=1/2,c=3/10,d=1`. Then `κ=9/50`, `α_D=1`, `α_SDPI=50/41≈1.2195>1`. With `C_A^0=11/10` and `δ=1/11`, the fibre margin `(1-δ)C_A^0=α_D` holds, yet the exact SDPI criterion `C_A^0>α_SDPI` fails for every `C_B`; correspondingly the Schur-capacity denominator fails: `η=κ/(1-ρ)=99/50>1`. Conversely, `η<1` (with `ρ=α_D/C_A^0`) implies `C_A^0>α_D/(1-κ)≥α_SDPI`, so route B (N7) automatically satisfies the exact SDPI margin. This reconciles the two notions of "fibre margin" in `SDPI_H2`/`SDPI_GRAM_CLOSE` (exact `α_SDPI`) and `SCHUR_CAPACITY_H2`/an earlier working report (`α_D`), and confirms an earlier working report's sharp sandwich without hidden hypotheses. Checks A1-A7.

### 2.2 Threshold correction to SDPI_GRAM_CLOSE Proposition 3

Proposition 3 assumes `κ≤K_1/n`, `β_0≤1+K_0/n`, `α≤C_A^0-m` and claims for `n≥max(4,2K_1)` the bound `β≤1+(K_0+2K_1)/n≤2` and `δ²≤4C_A^0K_1/n`. Exact maximization with `b=K_1/n` gives
\[
\frac{1+K_0/n}{1-b}\le1+\frac{K_0+2K_1}{n}\iff n\ge K_0+2K_1,
\qquad
\frac{1+K_0/n}{1-b}\le2\iff n\ge K_0+2K_1.
\]
Thus the displayed hypothesis `n≥max(4,2K_1)` is insufficient when `K_0>0`; replace by `n≥max(4,K_0+2K_1)`. Counterexample `K_0=10,K_1=1,n=4`: `β_0≤7/2`, `κ≤1/4` give `β≤14/3>4=1+(K_0+2K_1)/n` and `>2`; the claimed `δ²≤4C_A^0K_1/n` fails (`28/9>2` at `C_A^0=2`). At the repaired threshold `n=12`, equality `β=2` holds. an earlier working report already states the corrected threshold `max(2K_1,K_0+2K_1)`; `SDPI_GRAM_CLOSE`, `GENERAL_G_H2`, an earlier working report §3, an earlier working report §0, an earlier working report A3 and an earlier working report §1.2 retain the stale form. Checks B2.

### 2.3 Constant correction to SCHUR_CAPACITY_H2 Corollary 2.3

With `a=K_1/n`, `b=K_2/(δn)=K_2/(δn)`, the derived bound is `C_B≤(1+a)/(1-b)`. For a fixed `K`, `(1+a)/(1-b)≤1+K/n` is equivalent to
\[
n\Bigl(K-K_1-\frac{K_2}{\delta}\Bigr)\ge K\,\frac{K_2}{\delta}.
\]
For `K=K_1+K_2/δ+1` this requires `n≥K K_2/δ`, not `n≥2K_2/δ`. Counterexample `K_1=0,K_2=10,δ=1/2,n=40`: `C_B≤2`, but `1+K/n=61/40=1.525`. Exact equality occurs at `n=420`. A uniform repair with the claimed `2K_2/δ` threshold is `K=2(K_1+K_2/δ)`, valid for all `n≥2K_2/δ` (since `(a+b)/(1-b)≤2(a+b)` for `b≤1/2`). Affected text: `SCHUR_CAPACITY_H2` line 182 and an earlier working report §0.6/C3; check C3 there must be using special values where the inequality happens to hold. Checks B3.

### 2.4 Constant / testbed reconciliations verified

- **Weighted `W` equivalence:** `W/τ≤κ≤α_DW`; S1 `T=[[1,1/n'],[1/n',2/n'^2]]` has `W=1/n'^2`, `κ=1/2`, `α_D=n'^2/2`; S2 `T=[[1,1],[1,n'^2]]` has `κ=1/n'^2`, `W=1`. `α_SDPI≥α_D` strict whenever `C≠0`; use `α_D` (not `α_SDPI`) for the sharp upper factor (report).
- **Product-Gaussian single-pair Hermite family:** `||w_±||²=m!2^{-m}(1-2^{-m})`, `||w_++w_-||²=m!2^{1-m}(1-2^{1-m})`, `R_coh/n'^3=(1-2^{1-m})/(1-2^{-m})`, `A=m![1+(1-2^{1-m})/n']`, weighted quotient `→K_m=(2^{m-1}-1)/2^{2m-2}`; `m=2` gives `(2/3,2+1/n',→1/4)`. Independently verified `m=2,4,6` exact rational polynomials; all-`m` formulas checked `m=2..6` and report's exact derivation `PROVED`.
- **Wilson `V_2`:** `N_2=n'^4((n'-1)^2+n'^2)/128`, `D_2=n'^2(2n'-1)/128`, `R_coh^{(2)}=n'^2((n'-1)^2+n'^2)/(2n'-1)∼n'^3`; `A_0=(n'+1)(n'+3)/n'^2→1`, weighted quotient `(2n'^2-2n'+1)/(128(n'+1)(n'+3))→1/64` (`n'=4:5/896`). **report's `1/16` is wrong (factor 4; report erratum).** an earlier working report row `n^2ν^{(2)}_0=5/896` is also factor 4 too large; correct `5/3584`, while `n'^2ν^{(2)}_0=5/896`.
- **RP Gaussian `a=1,ρ=1/16`:** `κ=675/3619`, `W=675/69184`, `α_D=1472/77`, `α_SDPI=47/2`, `β=77/62`, `β_0=1472/1457`, `δ²=675/124`; new and old cross bounds both equal `δ²` exactly. Generalized family `κ(ρ,a)=a²(1-ρ)²(1+2a)/[(1+a(2-ρ))(1+a(2-ρ)+2a²(1-ρ))]`: `κ(1/16,1/4)=27/779`, `κ(1/16,4)=81/217`, limit `15/31`; legal `ρ_n=(n/(2n+4))^4↑1/16`, hence persistent `κ`. Non-Wilson `COUNTEREXAMPLE` to RP/positivity-only proofs only.
- **Cross-bound sharpness:** scalar example `(3/10,1/5,4/5,1/4)` gives `α=3/2,α_D=5/4,β0=5/6,β=1,κ=1/6,δ²=1/4`; 4×4 two-channel example gives `α_D=3/2,β0=6/5,β=40/33,κ=1/4,δ²=1/2`, new bound `20/33<4/5`.
- **Tower sums:** `Σ_{j≥1}1/n_{j-1}=2/n0` ⇒ `∏(1+K/n_{j-1})≤exp(2K/n0)`; `Σ_{j≥1}1/√n'_j` with `n'_j=2n_{j-1}=2^j n0` equals `(√2+1)/√n0=(2+√2)/√n1` (`n1=2n0`), matching `exp((2+√2)K/√n1)`; polynomial `n_j=n0(j+1)^q`, decay `n_{j-1}^{-p}` summable iff `pq>1`.
- **Gap constants:** `q_n=(2+1/n)^4≥16`, max `q_2=625/16`; official `m*=16ϖ/(625e²ℓ)`, improved `m_imp=ϖ/(16e²ℓ)`, ratio `625/256=2.44140625`.
- **X_avg/BL:** `(2+8/n')^4` values `256,81,625/16,6561/256,1185921/65536` at `n'=4,8,16,32,128`, decreasing to `16`; `K_direct=B+2E=B+800√(B/ϖ)` is smaller than `K_RP=2B+2E` by `B>0`; threshold `n'≥max(4,K²)`. Base-in-cube `C_sec` values `79/20,4019/576,730531/69632`, limit `18` (report confirms report's closed-link `3/10` is the wrong convention). Offset counts: base-in-cube per-offset `|T_w|=n^3(4n+|w|_1)`, `|C_w|=2n^3|w|_1`, averages `(n'+1)n'^3/4`, `n'^3/2`, seam ratio `2/(n'+1)` (report; SITE convention differs, report row-sum corrected to `D(n')=64n'^3-216n'^2+248n'-97`).

---

## 3. Quantifier audit (places where weaker testbed statements must not be substituted)

1. **All coarse gauge-invariant mean-zero `g`:** all degrees/chaos, superpositions, long/winding loops, rough/calm fibres. Single-plaquette trials (`V_1,V_2`, Hermite single-pair) are not operator norms; full-space product-Gaussian `R_coh≤n'^3` is `PROVED` for chaos≤2 and collinear two-edge monomials, with general multi-edge sector bookkeeping `PROOF SKETCH WITH GAPS` (an earlier working report item 3; do not cite as all-`g` proof).
2. **All orders in `β_W` / nonperturbative:** leading `V_2` is order `β_W^4` weighted leakage; uniform strong-coupling remainder `(U)` unproved; report headline must be kept at its proved scope.
3. **All legal tori/aspects:** `L≥2n+4`, `n'=2n`, even torus; base-in-cube convention for `C_sec`, `|T_w|`, `|C_w|`; `(BL)` fails uniformly in `L` at small `β_W` if single-link positivity holds; minimal-torus `(X_avg)⇒(BL)` constant `(2+8/n')^4≤256`.
4. **All intermediate non-Wilson tower laws `μ^{(j)}_{k,L}`**, uniformly in `j,k,L`: top-step Wilson estimates do not imply these (v7 Remark 123); the same constants `C_A^0,m,K_0,K_1,K_2,δ` must hold at every step and for all suffixes.
5. **Fixed positive margins:** `m=C_A^0-α_SDPI>0` or `δ∈(0,1)` must be fixed, not shrinking with `n`; `C_A^0=1` requires the stronger `α_SDPI≤1-c/n` (equivalently `C_A^{min}≤1-c/n`) plus `κ≤K/n²`, neither proved; shrinking-margin tower requires higher `p` (an earlier working report).
6. **Strict vs non-strict:** `S(C_A,C_B)⇔` non-strict Loewner; exact Schur needs `C_A>α` strictly; at the Gram threshold matrix is PSD (checked B1); `C_B` may be replaced by `max(C_B,1)` so suffix products are bounded by full products.
7. **No equivalence without hypotheses:** `(W)`/M2 need both fibre factors; `(H2)+BP_loc` not equivalent to `E`; `BP_loc` not `E`; Smith `E` independent of `(H2)`; literal all-tori `(BL)` false; `p=2` false in RP Gaussian; `R_coh≤Cn'^2` dead; `C_A^0=1` branch not proved for any `G`.
8. **Actual Wilson status:** every analytic input (`H1` all tori, `(H2)_diag`, `R_coh≤Cn'^3`, `C_wc≤K`, uniform `α_D`, `(BL)`, `(BP_f)` at weak coupling, λ_min(A) lower, all intermediate laws, Def.-44 limit/nontriviality/regularity) remains `OPEN`.

---

## 4. Live report cross-check status (as of snapshot)

- **report** (Opening 13 scout): submitted public candidate; new exact single-pair Hermite family `PROVED`; corrects report `1/16→1/64`; seam incidence alone refuted by report/157 nonlocal Gaussians; consumer constants rechecked here (A8,C6,C7,E3,E4). Its full-space claim is sub-scoped to single-pair family, not full-space.
- **report** (Opening 13 E1): chaos-2 exact pair classification and collinear monomial `R_coh=n'^3` (sharp constant `1` in those classes); item 1's "full-space solved" overstates item 3's admitted multi-edge gap; item 5 repeats stale `1/16` weighted quotient (should be `1/64`). Flagged §0.5/§2.4.
- **report / 131 / 133 / 130** (Opening 15): sharp fibre-factor equivalence `W/τ≤κ≤α_DW`, `α_D≤α_SDPI`, exact compressed Schur criterion, generalized RP family; all consistent with checks A3,A4,A6,A7,A8,B1. report's erratum on report (`α` weaker than `α_D`) agrees with §2.1. report direction typo `ρ_n↑1/16` noted.
- **report / 201** (Openings 16,22): corrected base-in-cube constants, aspect factor `16λ⁴B_dir`, hidden-map aspect-uniform counterexample; exact SITE/BASE offset distinction and corrected fixed-cube overlap row sum (an earlier working report). These are consumer-side environment checks, not new Wilson inputs.
- **report/369/370 referees and report errata currently skeletons/in progress**; this report supplies the H2/SDPI region's exact errata to them/integrator. No actual-Wilson closure in any report report read.

---

## 5. Files and reproducibility

All files are in `the working archive`; pure Python 3 stdlib (`fractions`, `math`), deterministic, no candidate code imported.
- `checks.py` - exact `Fraction` assertions 344 PASS / 0 FAIL: §A block algebra/two-α separation/S1,S2/RP-Gaussian; §B Gram/Schur closure constants + both finite-n threshold counterexamples + 4×4 strict-gap + dyadic sums; §C product-Gaussian/Hermite/V2/weighted/RP-Gaussian; §D √n/polynomial sums, gap `625/256`, `(2+8/n')^4`, `K_direct` vs `K_RP`, `C_sec`, offset counts; §E earlier working reports errata checks.
- `checks.log` - captured output (`python3 checks.py`; 344 PASS / 0 FAIL).
- `scan.py` - helper inventory only.
- Run: `cd the working archive && python3 checks.py`.

**Limitations.** (i) All checks are finite exact algebra / testbed arithmetic; they are not actual 4D SU(2) Wilson estimates. (ii) Floating-point comparisons appear only in §D for `√2`/`e` inequalities and are bracketed by explicit tolerances; all structural constants are exact `Fraction`. (iii) report reports are live and may change after snapshot; re-run `scan.py`/check diffs before final export.

---

## 6. Credits (internal + external context)

Internal lineage: `SDPI_H2` (report), `SDPI_GRAM_CLOSE` (report), `SCHUR_CAPACITY_H2` (report), `M2_LEAKAGE_PROOF` (report), `M2_COHERENCE` (report), `XAVG_RP` (report), `THEOREM_A_TO_SMITH`, `EXTRA_ASSUMPTIONS_IMPLY_H2`, report/087/089/132/134/137/141/145/286/290/291/294/295/320/322/330, report/120/130/131/133/134/147/201. External context only (no mathematical input to the algebra here; see `the working archive` for full survey and credits): Shoal `shoal/yang-mills-mass-gap` issues #8/#11; an external public claim `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0); Alpöge-Sussman (cite only, no licence); KITP statements 3/4; Clay CMI (unsolved); Piazza-Shen arXiv:2610.35286; Goldstein-Guevara `qed3-mass-gap` (Apache-2.0); Francescato Hexagon 2612.00919v3/2612.03348v2 (CC-BY-4.0); report labels all external claims `CLAIMED`/no bearing on 4D SU(2) Wilson.

**Bottom line:** The H2/SDPI consumer chain is exact and acyclic as conditional Hilbert-space algebra, with corrected constants/thresholds recorded above, but every actual 4D SU(2) Wilson input remains `OPEN`; Clay problem remains `OPEN`; no breakthrough claim is made.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
