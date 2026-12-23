# report - Cavalry Toron R7: independent Ritz/V_nz verification, full-G correction, and threshold updates

**Slot:** report (Cavalry Toron R7, Opening 1/4 support) · **Wave:** report · **Date:** 2026-12-23
**Labels:** `PROVED` (reduced constant-mode local-chart model, exact algebra/rational inertia), `PROVED-CONDITIONAL` (transfer under principal holonomy reduction), `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE` (reduced model only), `ERRATUM`, `OPEN`. **Actual 4D SU(2) Wilson remains `OPEN`; no breakthrough claim is made.**

---

## 0. Verdict at a glance

1. **Independent verification of the report/005 row-scalar Ritz sector (`PROVED` exact moments by a new method; `NUMERICAL` eigenvalues).** I built a fresh pure-stdlib exact moment engine (`indep_lib.py`) from the real-Wishart Bartlett decomposition `G=TT^T` (`T11^2~chi^2_3`, `T22^2~chi^2_2`, `T33^2~chi^2_1`, `T21,T31,T32` iid `N(0,1)`), independent of report's Stein/`EG` recursion and report's Pfaffian/Laguerre engine. It reproduces to printed precision: scalar K=4 a=1.2 `(3.28092,5.45499,7.36149,8.68871)`, `B/δ=41.6018`; K=7 a=1.2 `(3.27407,5.25248,7.05436,8.15895,9.76685,11.38306,12.51163)`, `B/δ=52.8903`; K=11 `B/δ=64.5041`; K=16 `67.4082`; K=23 `71.6563` (allowance `4.27188`); **K=34 total (scalar even d≤6 + pseudoscalar d·P(E) P≤4) at a=1, β=1 `B/δ=79.9584`, allowance `4.38151`** with first eight eigenvalues `(5.07766,6.41146,6.97631,7.54678,8.34207,9.64366,9.75987,10.72836)` bracketed consistently by report `certify_run.log`; at `a=2/5, β=21/100` `λ1=8.54284`, `B/δ=1.8584`, log `0.61973` (certified `>1.85087`). Logs: `verify_highk.log`.

2. **Major correction from full-G basis - independently confirmed (`PROVED` reduced model).** report and report restricted trial functions to `P(E1,E2,E3) e^{-aE1}` (plus `d·P(E1,E2,E3)`), i.e. functions of the **eigenvalues** of `G` and the pseudoscalar. The physical SO(3)-invariant space is all functions of the **six entries** of `G=VV^T` (plus `d·P(G)` in the odd sector). report's full-G discovery is correct and is independently reproduced here:
   - **K=7 full-G (degree≤1, a=1, β=1) exact generalized spectrum is rational:** `27/8` (once), `41/8` (multiplicity 5), `47/8` (once); exact rational inertia at `t=27/8,41/8,47/8` gives nullities `1,5,1`. Hence exact `B7/δ = (5 e^{-41/8}+e^{-47/8})/δ = 266.5504`, allowance `5.58556`, `V_nz`-added margin `9.122 δ` (independent check `checks_indep.py` PASS 24/0; log `checks_indep.log`).
   - **K=28 full-G (all G-monomials degree≤2) exact rational inertia certificate via my Bartlett engine:** at a=1, β=1 `B/δ > 429.9648`, `log > 6.06370`, `V_nz` margin `>14.714 δ` (float `429.9803`/`6.06374`, spectrum matches report: `3.278504, 5.011562×5, 5.343945, 6.875×9, 7.179004, 7.27383×5, 8.714608×5, 9.698547`). At **optimized rational a=27/25**: `B/δ > 435.1726`, `log > 6.07574`, `λ1 < 5.01065`, `λ1+Ω_nz = 8.38555 < L=9.01085`, `V_nz`-added margin `>14.8922 δ`. Logs `verify_fullg.log`, `exact_fullg28.log`, `exact_fullg28_opt.log`.
   - **Numerical extensions beyond report:** full-G even K=84 (degree≤3, a=1, β=1): `B/δ=574.8831`, allowance `6.35417`; full-G even K=28 + full-G odd `d·P(G)` with deg P≤1 (K=35, a=1): `B/δ=438.8160`, allowance `6.08408`. See `fullg_k84.log`, `odd_fullg.log`, `fullg_scan.log`.

3. **Threshold corrections (reduced constant-mode local chart; full-G supercedes row-scalar thresholds).** Using exact scaling `λ_j(β;a)=β^{-1/3}λ_j(1;aβ^{-2/3})`:
   - Row-scalar K=34: H_cl failure root `β_c≈0.17142` (a=1-scaled; optimized grid `0.17152`); with canonical `V_nz` added root `β_v≈0.61378` (a=1-scaled; scan grid `0.61554`); at β=0.21 `B/δ=1.8584` (`>1.85087` certified).
   - **Full-G K=28 optimized (`a=27/25` at β=1; scan grid a∈[0.80,1.30]):** `β_c≈0.10125` (optimized; a=1-scaled 0.10125), `β_v≈0.29901`; at β=0.21 `B/δ≈10.925` (float, optimized a≈1.04 scaled); at β=1 allowance `6.07574` certified.
   - Full-G K=35 (numerical): `β_c≈0.10120`, `β_v≈0.29855`; full-G K=84 (numerical): `β_c≈0.09113`, `β_v≈0.26733`.
   - Thus the constant-mode H_cl alone fails `(B°)` for all `β≥0.10125` locally (certified local-chart at explicit rational points; actual Wilson remains `OPEN`), and with the canonical `V_nz` extension for all `β≥0.2994` asymptotically from the scanned K=28 subspace. earlier working reports/report thresholds `0.1714-0.21` are superseded (not wrong lower bounds, just non-optimal subspaces). At β=0.21 the full-G K=20 exact certificate `B/δ≥10.0655` (report) and our K=28 numerical `≈10.925` both have large margin for the constant-mode obstruction; the compact-chart cutoff at β=0.21 remains `PROOF SKETCH WITH GAPS` (much easier with ~9× margin).

4. **`V_nz` audit and errata (`NUMERICAL` range, `PROVED` identities).** My independent two-splitting Ewald implementation (`ewald_indep.py`) gives mutual agreement `≤7e-15`, periodicity `≤2.3e-14`, matches earlier working reports table values to `6.4e-10`, `U(0)=0`, `U(1/2,1/2,1/2)=2.066494151`, `V_nz` corner `-3.374903941`, grid N=8 max `0` at origin, min at corner, osc `3.374903942`, local min search confirms corner, random interior max `-0.0315` (`ewald_indep.log` truncated after references due to restart, completed grid in `ewald_grid.log` and `checks_indep.log`).
   - **ERRATUM to report's extension formula:** report's `clip(|v_i|)/(2π)`, `clip(r)=min(r,π)`, does **not** agree with `V_nz` on commuting triples; it is off by factor 2 and misses the compact-chart folding `|v|→π-|v|`. Verified: at `|v|=(0.5,0.5,0.5)`, report extension gives `-0.111840`, while canonical folded extension (report eqs. (4.3)-(4.4); report eq. (3.1)) gives `-0.435268`. report's function still has range `[-3.374904,0]` and hence oscillation `3.374904` (because `clip(|v|)/(2π)` still maps onto `[0,1/2]^3`), so its numerical obstruction is unchanged; but the canonical extension is `d_i=min(|v_i|,π−|v_i|)/π` (equivalently `t_i=π d_i=min(|v_i| mod π, π−( |v_i| mod π))`). Also report's `d=α/(2π)` vs `2π|d|=2|α|` normalization is inconsistent; earlier working reports use `d=α/π`, `2π|d|=2|α|`.
   - **Minor wording correction:** report item 5 attributes `β_v≈0.6138` to "optimized a at each β"; `0.6138` is the a=1-scaled K=34 subspace root; the best a on report's own `scan_d6.json` grid gives `≈0.61554` (true refined optimum near `0.6138`, difference immaterial; both superseded by full-G `≈0.2990`).
   - No errors found in report's full-G numbers, canonical extension, or exact moment formula; independent checks confirm them. report's scalar numbers and report reproductions are confirmed. Actual-Wilson transfer and nonperturbative `V_eff` remain `OPEN`.

---

## 1. Independent scalar-basis verification (report/005)

Method: `indep_lib.py` uses `G=T T^T` Bartlett with exact integer moments `E[t11^{2m}]=(2m+1)!!`, `E[t22^{2m}]=2^m m!`, `E[t33^{2m}]=(2m-1)!!`, off-diagonals `(2m-1)!!`; trial `P(E1,E2,E3)e^{-aE1}` (even) and `dP(E1,E2,E3)e^{-aE1}` (odd), exact gradient/kinetic formula `K=4E[Tr(AGA)]` and odd formula verified algebraically. Log `verify_highk.log` (Bartlett moment cache warm-up ~390 s for K23, then K34 ~3 s):

| basis (scalar) | K | a,β | λ1 | B/δ | allowance |
|---|---:|---|---:|---:|---:|
| report K=4 even | 4 | 1.2, 1 | 5.45499 | 41.6018 | 3.72814 |
| report K=7 even | 7 | 1.2, 1 | 5.25248 | 52.8903 | 3.96822 |
| d=4 even | 11 | 1, 1 | 5.11696 | 64.5041 | 4.16673 |
| d=5 even | 16 | 1, 1 | 5.10414 | 67.4082 | 4.21077 |
| d=6 even | 23 | 1, 1 | 5.07766 | 71.6563 | 4.27188 |
| d=6 even+odd | 34 | 1, 1 | 5.07766 | 79.9584 | 4.38151 |
| d=6 even+odd | 34 | 2/5, 21/100 | 8.54284 | 1.8584 | 0.61973 |

These agree with report/005 and the exact brackets in report `certify_run.log` (`λ1..λ8` bracket values match all eight float eigenvalues to displayed digits; β=0.21 `λ1..λ4` match). report/005's proofs are valid lower bounds for this subspace; the full-G result below strictly strengthens them.

## 2. Full-G Ritz verification and extension (report and beyond)

Method: `fullg_lib.py` uses the same independent Bartlett exact moments, trial `F=P(G)e^{-aE1}` over polynomials in the six entries `(g00,g11,g22,g01,g02,g12)`, symmetric gradient `S_ij=∂P/∂G_ij` (off-diagonal `½ ∂/∂g_ij`), `A=S−aPI`, `K=4E[Tr(A_i G A_j)]`, `Pot=E[P_iP_j E2]`, exact Fraction arithmetic. The odd full-G block (`odd_fullg.py`) uses `F=dP(G)e^{-aE1}`, `S=E[E3 P_iP_j]` (`E3=det G`), `K=E[P_iP_jE2+2E3(P_i TrA_j+P_j TrA_i)+4E3 Tr(A_i G A_j)]`.

| full-G certificate | K | a, β | result | label |
|---|---:|---|---|---|
| even deg≤1 exact spectrum | 7 | 1, 1 | `27/8`; `41/8`×5; `47/8`; exact `B/δ=266.5504`, allowance `5.58556`, `V_nz` margin `9.122δ` | `PROVED` (model, exact inertia nullities 1,5,1) |
| even deg≤2 a=1 | 28 | 1, 1 | certified `B/δ>429.9648`, `log>6.06370`, `V_nz` margin `>14.714δ`; float `429.9803`/`6.06374` | `PROVED` (model, exact rational inertia) |
| even deg≤2 a=27/25 | 28 | 27/25, 1 | certified `B/δ>435.1726`, `log>6.07574`, `λ1<5.01065`, `λ1+Ω_nz=8.38555<L`, `V_nz` margin `>14.8922δ` | `PROVED` (model, exact rational inertia) |
| even K28 + odd deg≤1 | 35 | 1, 1 | float `B/δ=438.8160`, allowance `6.08408`, roots `0.10120/0.29855` | `NUMERICAL` |
| even deg≤3 | 84 | 1, 1 | float `B/δ=574.8831`, allowance `6.35417`, roots `0.09113/0.26733` | `NUMERICAL` |

Roots use scaling `λ_j(β;a)=β^{-1/3}λ_j(1;aβ^{-2/3})`; full-G K28 optimized scan (`fullg_scan.log`) at β=1 finds `a≈1.08`, `B/δ=435.1777`, allowance `6.07575`, H_cl root `β_c=0.10125`, `V_nz`-added root `β_v=0.29901`; at β=0.21 optimized `B/δ≈10.925`. report's certified K28 a=1 `429.977` is consistent with our stronger float/certified values and exact K28 a=27/25 gives a modest certified improvement (`435.17`, allowance `6.07574`). K84 and K35 are numerical only (even/odd subspace truncations), no exact rational certificate.

## 3. `V_nz`, canonical extension, and errata

- Independent Ewald two splittings (`ewald_indep.py`): reference values agree to `<6.4e-10`, mutual agreement `<7e-15`, periodicities `<2.3e-14`; `U(1/2,1/2,1/2)=2.066494151`, `Ω_nz=√3π−U=3.374903941` (`checks_indep.log` PASS).
- Canonical extension (report eqs. (4.3)-(4.4), report eq. (3.1)): `t_i(V)=min(|v_i| mod π, π−(|v_i| mod π))∈[0,π/2]`, `d_i=t_i/π`, `Ṽ_nz(V)=U_hol(t)−2|t|`; SO(3)-invariant (depends only on row norms), bounded, agrees with `V_nz` on commuting Weyl cell `[0,π/2]^3`, range `[-3.374904,0]` (numerical grid N=8; local min at corner; random interior ≤−0.0315). Oscillation exactly `3.374904` given nonpositivity on the box (`NUMERICAL`).
- **Erratum report extension:** `clip(|v_i|)/(2π)` with `clip(r)=min(r,π)` is factor-2/folding wrong for the commuting holonomy variable; at `|v|=0.5` it gives `-0.11184` vs canonical `-0.43527`. Its range/oscillation still equal `[-3.374904,0]`/`3.374904`, so the numeric obstruction survives; replace with canonical folded form. report `d=α/2π` vs `2π|d|=2|α|` convention slip. Minor: `β_v≈0.6138` is the a=1-scaled K34 root; best a on report's scan grid is `≈0.61554`.

## 4. Scope, credits, and OPEN items

- **External context (per report verified survey):** Clay YM status remains **Unsolved**; an external public claim October package (`yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6`, Apache-2.0) is existence-only (no unique limit/mass gap); Shoal issues #8/#11 closed verification/protocol items; Alpöge-Sussman (no licence, cite only) is SU(2), subsequential, one observable; Goldstein-Guevara 3D abelian Higgs (`marikgoldstein/qed3-mass-gap`, Apache-2.0) and Francescato 3D SU(2) (Hexagon CC-BY-4.0) are adjacent-dimension; rStation/arhancanli/Yi Yu are `CLAIMED`/unrefereed comparators only. No external result is used as an input here.
- **`OPEN` (actual 4D SU(2) Wilson):** `(B°)`, `(B_tun)`, `E`, `FVC`, `(H1)`, `(H2)`, `P`, mass gap; nonperturbative `V_eff^(s)` and its oscillation; whether its invariant oscillation matches the canonical `Ṽ_nz` or is larger.
- **`OPEN`/`PROOF SKETCH WITH GAPS` (model):** compact-chart cutoff at β=0.21 (large 9× margin now), continuum monotonicity of optimized B_K for all β≥0.21 beyond checked grid/scaling, exact rational certificate for K84/K35, full invariant odd sector `d·P(G)` beyond degree 1, exact extremal-potential problem L2.

## Files
`REPORT.md`; `indep_lib.py` (Bartlett scalar exact engine); `fullg_lib.py` (full-G exact engine); `exact_cert_indep.py`, `exact_fullg28.py`, `exact_fullg28_opt.py` (exact rational inertia certificates); `checks_indep.py` → `checks_indep.log` (24 PASS/0 FAIL, 6.3 s); `verify_highk.py` → `verify_highk.log`; `verify_fullg.py` → `verify_fullg.log`; `explore_odd.py` → `explore_odd.log`; `fullg_scan.py` → `fullg_scan.log`; `fullg_k84.py` → `fullg_k84.log`; `odd_fullg.py` → `odd_fullg.log`; `ewald_indep.py` → `ewald_indep.log`; `ewald_grid.py` → `ewald_grid.log`; `scan_json_summary.py`.

## Reproduce
```sh
cd [redacted]/yang-mills/the working archive
python3 checks_indep.py > checks_indep.log              # 24 PASS / 0 FAIL, ~6 s
python3 verify_fullg.py > verify_fullg.log              # K7 exact + K28 float
python3 exact_fullg28.py > exact_fullg28.log            # K28 a=1 exact certificate (~30 s)
python3 exact_fullg28_opt.py > exact_fullg28_opt.log    # K28 a=27/25 exact certificate (~35 s)
python3 fullg_k84.py > fullg_k84.log                    # K84 float (~136 s)
```

**One-line verdict.** Independent Bartlett/Wishart exact checks confirm the row-scalar R7 numbers and report's full-G breakthrough (`K=7` exact rational spectrum; `K=28 a=27/25` certified `B/δ>435.17`, allowance `6.0757`; `K=84` numerical `6.354`), correct report's non-canonical `V_nz` extension, and update local-chart thresholds to `β_c≈0.101` (H_cl) and `β_v≈0.299` (with canonical `V_nz`); actual 4D SU(2) Wilson remains `OPEN`. Public submission via `the release process/submit_public.py --wave report --slot report --theme block`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
