# report (B1) - mass-gap routeI consumer bridge: exact transfer constants, dyadic collapse, and C13 separators

**Slot:** report (C13, Bridge/Consumer 1). **Workdir (all writes):** `the working archive` only.
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`.

## 0. Verdict

1. **Consumer-chain theorem (`PROVED-CONDITIONAL` on named mass-gap routeI inputs; algebra `PROVED`).** For `|β_W|<64/357`, `ϖ=1-α_4=1-69|β_W|/[64(1-(9/2)|β_W|)]∈(0,1]`: `(BL)` with `C_∂` plus `(BP_f)` gives `p=1 (X_avg)` with `ε_X≤B/n'`, `B=C_∂/ϖ`; conversely `p=1 (X_avg)` gives on minimal-side tori (`n'≥4`) `(BL)` with `C_∂≤B(2+8/n')^4≤256B` (limit `16B`); and either gives dyadic `H2` `C_A≤1/ϖ+O(n'^{-1/2})`, `C_B≤1+K/√n'`, `K=B+800√(B/ϖ)`, provided `n'≥N_0=K²`. **New consumer corollary:** for `N_1≥K²`, `∏_{i=j}^k C_{B,i}≤exp((2+√2)K/√N_1)≤e^{2+√2}=30.3923…`, independent of `B,ϖ`; the loss is only one finite tower-start shift.
2. **Sharp independence (`PROVED` synthesis of earlier working reports).** `(BL)` can fail while `(X_avg)` is `L`-uniform (1D Ising block-product: `‖S_L‖≥L(q_n/2)→∞`, `ε_X≤1`; 2D `Z_2` tubes `‖S‖=32L_x/273`, `ε_X=16/273`). Both `(BL)` and `(X_avg)` can vanish while `(H2)` fibre `C_A^{min}` diverges (report hidden-only ladder: `D_x=0∀x`, `S=0`, `ε_X=0`, but `C_A^{min}≥k²/[L D_k(λ)]→∞` for `J_j=k_j,L_j=2k_j+4`; at `λ=3` exact `C_A^{min}L=(5,6,153/23,22/3,1625/201,258/29)` for `k=1..6`). Product blocks satisfy full-`L²` `p=1` all `d` (`ε_X≤1-((n'-1)/(n'+1))^d`, report) while aspect-limit `(BL)` can fail.
3. **Layer-route obstruction (`PROVED` algebra from report + report).** On the report AR(1) local Gaussian (exact iid `N(0,1)` coarse law), any `(LD)` pair has `ρ≥a²`; with product `(SC)` constant `C_sec≥c_1/(1-ρ)`, `B_dir≥C_L²q²c_1/(1-a²)²→∞` as `a↑1`, so `E=O((1-a²)^{-1})`, `K=O((1-a²)^{-2})`, `N_0=O((1-a²)^{-4})`. Even exact product coarse law cannot make `(LD)+(SC)` uniform in fine correlation length.
4. **Certified checks (`bridge_checks.py` → `logs/bridge_checks.log`, all PASS, exit 0).** Exact `Fraction` checks: `(2+8/n')^4` values max `256` at `n'=4`; `ϖ` at 7 rational couplings; transfer table `(B,E,K,N_0,prod_bound)`; report `D_k(3)` table and `D_1(λ)=2/(λ²+1)`; report `C_cc=I_L` for `(a,L)=(1/2,3),(3/4,3),(1/2,4)`; `1/(1-a²)²` values `16/9,256/49,10000/361,100000000/39601`; dyadic `Σ2^{-m/2}=2+√2`.
5. **Actual 4D SU(2) Wilson remains `OPEN`.** No a Clay-level result/a breakthrough claim; `(BL)`, `p=1 (X_avg)`, uniform `(H2)`, `(LD)`, `(SC)`, weak-coupling `(BP_f)`, mass gap `OPEN`.

## 1. Transfer chain and proof

With `S=Σ_xD_x`, `A=Σ_x(I-P_T)`, `(X_avg)` is `S≤ε_XA`; `(BP_f)` is `n'^{-d}⟨F,AF⟩≥ϖ Var(F)` (v7 Thm 72(i), `QUOTE`, `|β_W|<64/357`, `n'≥4`); `R_{n'}≤160000(n')^4` (v7 Thm 119). Theorem 1:
1. `(BL)` (`‖S‖≤C_∂(n')^3`) + `(BP_f)` ⇒ `(X_avg)` with `B=C_∂/ϖ` (XAVG_RP Thm 2.1).
2. `(X_avg)` with `ε_X≤B/n'` ⇒ `C_∂≤B(2+8/n')^4≤256B` on minimal tori, since `0≤S≤A≤|X'|I=(bL)^d I`.
3. `η≤E/√n'`, `E=400√(B/ϖ)`, `K=B+2E=B+800√(B/ϖ)`, `N_0=K²`; for `n'≥N_0`, `C_A≤(1/ϖ)/(1-E/√n')`, `C_B≤1+K/√n'`.
4. For dyadic `n'_j=2^{j-1}N_1`, `N_1≥N_0`, `∏_{i=j}^kC_{B,i}≤exp((2+√2)K/√N_1)≤e^{2+√2}` because `1+x≤e^x`, `K/√N_1≤1`, `Σ_{m≥0}2^{-m/2}=2+√2`.

Proof: (1)-(3) exact XAVG_DIRECT §2/§4.1 algebra, rechecked in `bridge_checks.py` §§1-3,7; (4) as displayed. ∎

**Consumer reading.** The `H2` summability loss is `≤30.4` once the tower starts at `N_1=⌈K²⌉`; all analytic difficulty sits in obtaining finite `C_∂` or `B`. On minimal tori `p=1 (X_avg)` is not weaker than `(BL)` (factor `≤256`); only `L`-growing aspect regimes evade the no-bypass bound.

## 2. Independence table (`PROVED` synthesis)

| Model | `(BL)` | `p=1 (X_avg)` | `(H2)` fibre | Source |
|---|---|---|---|---|
| 1D Ising block-product | FAILS: `‖S_L‖≥L(q_n/2)→∞` | HOLDS `L`-uniform: `ε_X≤1`, ratio `→q_n/a_n∈(0,∞)` | uniform-`L` `OPEN`; finite `M=8` `NUMERICAL` | report |
| 2D `Z_2` tube `L_x×2`, `n'=2`, `m=1/2` | FAILS: `‖S‖=32L_x/273` | HOLDS: `ε_X=16/273` exact, `L_x`-indep. | all-`L_x` formula `OPEN` | report (exact `L_x=4,6,8`) |
| Hidden-only alternating ladder | HOLDS zero: `D_x=0`, `‖S‖=0` | HOLDS zero: `S=0`, `ε_X=0` | FAILS: `C_A^{min}≥k²/[L D_k(λ)]→∞` | report lower bound; `D_x=0` exact |
| Product-block laws (any `d`) | may FAIL aspect limit | HOLDS full-`L²`: `ε_X≤1-((n'-1)/(n'+1))^d` | product baseline `C_A=C_B=1` (`QUOTE` v7 Prop.103) | report |
| report AR(1) Gaussian | `OPEN` | `B_dir≥C_L²q²c_1/(1-a²)²→∞` (`OPEN` actual `ε_X`) | `OPEN` | report |

**Corollary 2.** `(BL)`, `(X_avg)` and `H2` pinning are logically independent: zero boundary leakage (`ε_X=0`) does not bound `C_A^{min}` (row 3); `(BL)` failure does not force `(X_avg)` failure at growing aspect (rows 1-2); product-block `(X_avg)` does not give uniform `(BL)`.

## 3. Layer-route consumer corollary

report: for `Q=(1+a²)I-a(S+S^T)`, `c_y=h_{2y+1}-ah_{2y}` (exact product iid coarse law), any `(LD)` pair obeys `ρ≥a²` via deepest-layer ratio `‖P'_x(c_y∘c)‖²/ρ^{2d(y)}≥c(a,ρ)(a²/ρ)^{d_max}→∞`. With `C_sec≥c_1/(1-ρ)` (report Thm 2.1), **Corollary 3 (`PROVED` algebra on report family):**
`B_dir=C_L²q²C_sec/(1-ρ) ≥ C_L²q²c_1/(1-a²)²→∞`, and `K=B_dir+800√(B_dir/ϖ) ≥ 2·256√ϖ/(1-a²)²`, so the consumer tower start `N_0=K²=Θ((1-a²)^{-4})`. Exact factors `1/(1-a²)²` at `a=1/2,3/4,9/10,99/100`: `16/9,256/49,10000/361,100000000/39601`. This says nothing about actual `(X_avg)`/`(BL)` failure for AR(1); it proves the `(LD)+(SC)` architecture cannot be uniform in fine correlation length.

## 4. Consumer map to mass-gap route/II and C01-C25

- **mass-gap routeI DAG:** `(BP_f)` + `(BL)` `⇒` `p=1 (X_avg)` (`B=C_∂/ϖ`) `⇒` `η≤E/√n'` (`E=400√(B/ϖ)`, `R≤160000n'^4`) `⇒` `S(n',n;C_A,C_B)` (`C_A≤1/ϖ+O(n'^{-1/2})`, `C_B≤1+K/√n'`, `K=B+800√(B/ϖ)`) `⇒` dyadic product `≤e^{2+√2}` for `N_1≥K²` `⇒` Cor.102/`BP_loc` (modulo Def.-44 limit, nontriviality, regularity).
- **Missing lemmas:** actual-Wilson `(BL)`/direct `S≤(B/n')A` at `β_W>0` `OPEN`; non-product `(SC)` `OPEN`; all-layer `(LD)` `OPEN` (report kills uniform local-Gaussian version); uniform fibre `C_A^{min}` and summable `C_B` `OPEN` (report zero-leakage ladder shows independent obstruction).
- **Campaign links:** C01/C11 (`C_A^{min}` benchmark ladder), C12 (SDPI/Cor.102 receives `e^{2+√2}` and `K`), C13 (integration of report/209), C14 (product-block full-`L²` baseline), C22 (no-bypass `≤256` transfer constant), C15/C21 (tubes/testbeds). **mass-gap route:** no new input; `E/(H1)/(H2)/(P)` remain `OPEN`; Clay problem unsolved.

## 5. Red-team audit, labels, files

No overclaim: Theorems/Corollaries are exact algebra plus inherited PROVED model-class facts; AR(1) is a 1D local Gaussian `(LD)` counterexample, not an `(X_avg)` counterexample (no full-`L²` `ε_X` computed). Quantifiers: minimal-side no-bypass `≤256`, dyadic bound requires `N_1≥K²`; general-`L` bound is `B(bL/n')^d` (report aspect caveat). Constant rechecks all PASS (`bridge_checks.log`). Labels: algebra/corollaries `PROVED`/`PROVED-CONDITIONAL`; synthesis table `PROVED`; finite H2 `NUMERICAL`; actual Wilson `OPEN`; no a Clay-level result/a candidate result.

Files: `the working archive`; `the working archive`; `the working archive`; `the working archive` (diagnostic exact-Fraction linear-Gaussian probe, not used as a theorem); scratch `explore_geom.py`, `test_local.py`, `test_mono.py`. Public candidate only via `submit_public.py --wave report --slot report`; no `the public repository` edits.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
