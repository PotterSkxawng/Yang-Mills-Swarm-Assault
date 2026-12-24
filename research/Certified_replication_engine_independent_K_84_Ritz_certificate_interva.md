# earlier report - C24 certified replication engine: independent exact K=84 Ritz certificate, interval audit, and Ewald cross-validation

**Slot:** earlier report · **Campaign:** C24 (certified computation / interval replication engine) · **Role:** S1 scout/literature + replication
**Labels (strict):** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`. All actual 4D SU(2) Wilson targets remain `OPEN`; no result here is an actual-Wilson theorem.

---

## 0. Verdict at a glance

1. **Independent exact K=84 certificate reproduced (`PROVED` finite rational algebra; model statement as earlier report).** A fresh pure-stdlib engine (`ritz_k84.py`) built from a **brute-Wick column moment enumeration** (not the source slot's Stein recurrence), an independently assembled `G=VV^T` pencil, and exact rational Sylvester congruence reproduces:
   - K=7 exact generalized spectrum `27/8, 41/8 (×5), 47/8`; `B_7/δ = 266.550435`, `Ω_allow > 5.585563`.
   - K=28 spectrum first eight `3.278504, 5.011562×5, 5.343945, 6.875×9` and `B_28/δ = 429.980288`, `Ω_allow > 6.063739`.
   - K=84 (all 84 monomials of degree ≤3 in the six entries of `G`, `a=β=1`) first eight `3.274349, 4.833764×5, 5.265760, 6.594499`, last `15.1599502064`; 83 exact rational inertia certificates give `λ_1 < 4.833763798`, `B_84 ≥ 7.018043830718×10^{-2} > 574.883061 δ_ub`, `Ω_allow(84) > 6.354167`; exact Taylor lower bounds certify the all-β threshold `β ≥ 19/200 = 0.095` with margin `1.1626` (and fail at `0.09`, value `0.9488`). This independently validates earlier report's headline certificate; all constant-mode/local-chart caveats of earlier report remain unchanged.
2. **65+ checks interval engine audit (`PROVED` certified enclosures).** `replib.py` + `audit_w38.py` implement outward-rounded `Decimal` intervals (guarded correctly-rounded `exp/ln/sqrt`, Machin π, positive-series Bessel `I_n`, θ3/θ_free with rigorous tail) and exact rational algebra. Independent checks cover five landed report reports:
   - **earlier report:** all eight `Ω_crit(β)` values at β=0.21,0.25,0.30,0.40,0.50,1,2,10 (e.g. `Ω_crit(0.21)=9.50961359439`, `Ω_crit(1)=12.0915373106`), `Ω_crit^0(1)=Ω_crit(0.25)`, `√3π=5.4413980927027`.
   - **earlier report:** `δ−c=7.4508838×10^{-9}`, `a_*`, `log(3/δ)=10.1094646002`, `r_min=0.9997558742755549`, `G(1/450)`, `G(1/69)`, `G(1/4096) < a_* < G(1/4097)`, `M_∞=1−e^{−2c}`, rank-2 `ψ_1=2.4413317351×10^{-4} > 1/4097`, and exact integer dilation certificates (`2^89<63^15`, `2^84>63^14`; sharp ψ pair `4097²·2^65<63^15`, `4097²·2^60>63^14`).
   - **earlier report:** all five M=1..5 power-sum collision pairs verified in `Fraction` arithmetic (Δp at first differing moment `4/25, -9/128, 720/28561, -63/8000, 175/55296`) with Newton reconstruction; floor example `T_6=4≠3T_2`.
   - **earlier report:** exact scalar max identity `max_η[2abη−(2ab−b²)η²]=a²b/(2a−b)` at `η*=a/(2a−b)`, exact 2×2 sharp residual eigenvalue, PSD rank-one extremizer, ratio identity `(2√r+r)/(√r/(2−√r))=4−r`, and Bessel table at β=0.5,1,2,N=4.
   - **earlier report:** certified roots `x_B=9.0108526119211074515…` (`F(x_B)=δ`), `x_0=0.4865695005863…`, `M_eff(x_B)=1.0000003004189952`, `log M_eff=3.004189501×10^{-7}`, `X(a_*)−c=3.667002×10^{-11}>0`, and leading ratio `(M_eff−1)/e^{−5x_B/3}=1+7.39×10^{-10}`.
3. **Independent Ewald check of earlier report/earlier report (`NUMERICAL`, 12-14 digits).** A fresh Poisson+Ewald split at `T=π` (`ewald_audit.py`) gives `U_{1l}(0)=O(10^{-15})`, `U_{1l}(1/2,1/2,1/2)=2.066494150942`, `U_{1l}(1/4,1/4,1/4)=1.699537591989`, `U_{1l}(1/3,0,0)=1.422112197370`, `Ω_nz=3.374903941761`, `V_nz(1/4,1/4,1/4)=−1.021161454362`. Thus earlier report's factor-2 clip/`d=α/(2π)` erratum is independently confirmed (`COUNTEREXAMPLE` to the printed earlier report extension formula only; no Ritz/bound value changes).
4. **Audit notes (non-load-bearing).** (i) earlier report's displayed table values are labelled "upper bounds" but are 4-significant-digit roundings; some lie slightly below the true upper endpoint (e.g. `ρ_4^sharp(0.5)=5.76223×10^{-4}` vs displayed `5.762×10^{-4}`; `δ_4^sharp(1)=0.0917749` vs `9.177×10^{-2}`); strict bounds must use its CSV/interval log. (ii) earlier report's printed integer pair `4097·2^{70}<63^{15}` and `4097·2^{30}>63^7` is true but weaker than the sharp minimality pair `4097²·2^{65}<63^{15}` and `4097²·2^{60}>63^{14}` (verified). (iii) earlier report's `β≥0.09` float estimate `0.9550` vs exact 101-term Taylor lower bound `0.9488` differ by Taylor truncation; both fail, threshold bracket `(0.09,0.095]` unchanged.

---

## 1. Deliverables and reproducibility

All files in `the working archive report/`, pure Python 3 stdlib, deterministic, no network/file reads by computation scripts:

| File | Content | Result |
|---|---|---|
| `replib.py` | exact `Fraction` helpers, symmetric inertia, outward-rounded `Decimal` interval arithmetic, Machin π, Bessel `I_n`, θ3/θ_free, power sums/Newton | engine |
| `audit_w38.py` → `audit_w38.log` | 70 independent checks over earlier report/031/046/025/070 | **70 PASS / 0 FAIL** |
| `ritz_k84.py` → `ritz_k84.log`, `test_k7.log`, `test_k28.log` | independent brute-Wick K=7/28/84 Ritz pencil + exact rational inertia + Taylor bounds | **PASS**, all-beta `β≥0.095` |
| `ewald_audit.py` → `ewald_audit.log` | independent Poisson+Ewald `U_1l`, `V_nz`, clip mismatch | matches to `<5×10^{-13}` |
| `manifest.json` | commands, SHA-256, runtimes, dependency notes | see §4 |

Reproduce:
```sh
cd the working archive report
python3 audit_w38.py > audit_w38.log          # 70 PASS / 0 FAIL
python3 ritz_k84.py 1 > test_k7.log           # K=7 exact
python3 ritz_k84.py 2 > test_k28.log          # K=28
python3 ritz_k84.py 3 > ritz_k84.log          # K=84 (~231 s loaded)
python3 ewald_audit.py > ewald_audit.log
```

---

## 2. Independent K=84 engine details

**Moment engine.** For `G=VV^T` with `V` a 3×3 standard Gaussian matrix, each `G_{ij}=Σ_c V_{ic}V_{jc}` is expanded over the three columns. A tally of `m≤8` factors contributes `Σ_{color:[m]→{0,1,2}} ∏_{columns} ∏_{rows} (n_r−1)!!` (zero if any row count odd). This brute-Wick enumeration is cached by tally and cross-checked against K=7 exact rational spectrum and K=28 published float spectrum; it uses no Stein recursion. Scaling uses `Dmax=2dmax+2`, `sm(exp)=mom(exp)·q^{|exp|}·(4p)^{Dmax−|exp|}` for `p=q=2` (`a=1`); the 6-derivative symmetric gradient `qD_sym−pPI` yields the exact pencil `S`, `T`, `Pot`, `H=T+q²Pot`. Generalized eigenvalues are obtained by Cholesky+Jacobi (float) only as trial upper bounds; every `μ_j=num/10^9` is then certified by exact congruence inertia of `10^9 H − num·q² S`: `n_-(A_j) ≥ j+1`.

**Certified output (our independent run).**
- `K=84` float first 8: `3.274349, 4.833764×5, 5.265760, 6.594499`; last `15.1599502064`.
- `μ` at j=10,20,30,40,50,60,70,80,83: `6.594498592, 6.791328392, 8.625000002, 8.625000002, 9.187780143, 10.500000002, 11.620803123, 13.428880758, 15.159950208` (identical to earlier report).
- `B_84_lb = 7.018043830718×10^{-2}`, `B_84_lb/δ_ub = 574.883061`, `Ω_allow(84) > 6.354167`, `λ_1 < 4.833763798`, `PASS`.
- Exact β thresholds using `X = ceil_{10^{-4}}(β^{-1/3})`: `β=0.12: 2.6312`, `0.11: 1.9552`, `0.105: 1.6625`, `0.102: 1.5008`, `0.1: 1.3985`, `0.095: 1.1626` all `>1`; `0.09: 0.9488`, `0.085: 0.7291`, `0.08: 0.2764` fail.
Thus the K=84 rational certificate and its scaled local-chart consequence `β≥0.095` are independently replicated (`PROVED` finite algebra).

---

## 3. Audit table (summary; full PASS lines in `audit_w38.log`)

| Slot | Claim independently checked | Independent result | Status |
|---|---|---|---|
| earlier report | `Ω_crit(β)` table (8 values), `Ω_crit^0(1)=Ω_crit(0.25)`, `√3π` | all match to `<6×10^{-9}`; strict monotone table | `PROVED` certified / `NUMERICAL` values |
| earlier report | `δ,c,a_*`, `log(3/δ)`, `r_min`, `G(1/n)`, `M_∞`, `ψ_1`, 15× dilation integers | all match; sharp ψ pair verified; printed pair weaker but true | `PROVED` certified |
| earlier report | M=1..5 collisions `Δp`, Newton reconstruction, floor example | exact `Fraction` match | `PROVED` |
| earlier report | quadratic max, 2×2 sharp eigenvalue, PSD extremizer, identity `4−r_N`, 3 Bessel table rows | exact algebra + interval match (displayed values 4-sig rounding) | `PROVED` algebra / `NUMERICAL` table |
| earlier report | `x_B`, `x_0`, `M_eff`, `log M_eff`, `X(a_*)−c>0`, leading ratio | certified brackets; `x_B` to 17 decimals | `PROVED` certified computation |
| earlier report/017 | K=7/28/84 spectra/certificates, `U_1l`/`Ω_nz`/clip mismatch | exact/K=84 replicated; Ewald `<5×10^{-13}` | `PROVED` / `NUMERICAL` |

---

## 4. State map, credits, and top three concrete C24 attacks (S1)

**State map.** Landed report reports already audited here cluster in C01 (toron/principal box: earlier report,016,017), C02 (fixed-box compression: earlier report,031), C03 (tightness red team: earlier report,046), C05 (zero-free/tuned box: earlier report). Their actual-Wilson targets all stay `OPEN`. External handoff (`external_research/HANDOFF.md`, earlier report snapshot) contains no new 4D pure-YM weak-coupling input: Clay remains "Unsolved"; an external public claim October package `yang-mills-group/YM` pin `319ecd5274241200b27bb5b143a59133fd670ea6` is Apache-2.0 existence-only; Alpöge-Sussman has no licence (cite only, no copy); Goldstein-Guevara 3D abelian Higgs `marikgoldstein/qed3-mass-gap` (Apache-2.0, reuses `balaban-lean` Apache-2.0) and Francescato 3D SU(2) Hexagon 2612.00919v3/2612.03348v2 (CC-BY-4.0) are adjacent-dimension; rStation/Zenodo/arhancanli are unrefereed/cite-only. No external claim is used as a mathematical input.

**Top three concrete attacks for C24.**
1. **Complete exact rational replication of the odd K=34/35 block and optimized-`a` K=84 threshold.** Extend our brute-Wick pencil with the `det V·P(G)` odd sector, certify `B_35` and the scaled `β_v` root at explicit rational `a` values, then repeat exact inertia at an optimized rational `a` (e.g. `a0=27/25`) to verify whether `Ω_allow` crosses the `Ω_nz` budget at `β=0.21`; deliver exact rational certificates, not floats. Kill test: any certified `μ_j` below the `V_nz`-added budget at `β=0.21` either overturns the low-β obstruction or closes the `[0.21,0.614)` gap.
2. **Independent certified fixed-box trace bracket for C02.** Use `replib.py`'s interval Bessel/θ engine plus exact rational truncated-plaquette quadrature to independently reproduce and tighten earlier report's `(1,1,1)` slice intervals; target a rigorous certified bracket at `β=0.5,N=4` without relying on earlier report floats, and expose any quadrature-grid mismatch. Kill test: if the certified upper bound falls below `1/8192`, that is a fixed-box trace candidate; if only the tail is certified, report the exact unresolved matrix-entry gap.
3. **Run the replication engine over all report exact counterexamples / series / rational certificates.** Port the Q(√2) coherence enumeration, PTE/Thue-Morse barriers, β^16/β^18 series, 463 monomials, and finite-group separators into `audit_w38.py` as independent regression checks, with an explicit `claims_ledger` mapping each slot claim to `PROVED`/`NUMERICAL`/`COUNTEREXAMPLE`/`OPEN`. This is the fastest way to catch propagated constant/sign errors before public export.

**Labels.** `PROVED`: finite rational/algebraic certificates and exact power-sum/identity checks (model/finite statements only). `NUMERICAL`: Ewald/transcendental enclosures and tables. `COUNTEREXAMPLE`: earlier report printed clip extension mismatch (statement-level) and abstract counterexamples reported by earlier report/046. `OPEN`: actual 4D SU(2) Wilson `(B°)`, `(B_tun)`, `E`, fixed-box trace target, mass gap, Clay.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
