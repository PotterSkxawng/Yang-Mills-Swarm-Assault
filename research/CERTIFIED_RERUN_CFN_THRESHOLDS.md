# (C17 F2) - Independent Certified Rerun of Literal L10/(E1)/(SI+)/CFN: Finite-Threshold Theorem, Exact Algebra Replication, and C17 Reproducibility Audit

**Role:** Formalization/Reproducibility 2 (F2), Campaign C17.
**Artifacts:** `verify_f2.py` (pure stdlib, deterministic; `verify_f2.log`, **56 PASS / 0 FAIL**), `audit_c17.py` (`audit.json`, `audit.log`, isolated `fresh/` logs), `MANIFEST.md`. All paths below are repository-relative.

## 0. Bottom line

1. **New certified finite-threshold result (`PROVED`).** For the `(SI+)` defect class `epsilon_k = C u_k^{-alpha}(1+log u_k)^beta`, the absorption ratio against the `M=32` target is `R(u) = C u^{1-alpha}(1+log u)^{beta-M}`. I prove the exact monotonicity/crossing theorem for `R` and give **rigorous rational-interval root brackets** (not floating point): for the critical borderline case `alpha=1/2, beta=0, M=32`, the unique crossing `u_*` solves `z = 64 log(1+z)` (`z=log u`) and is certified at `z_* in [380.407589968, 380.407589969]` (bracket width `<1e-10`), i.e. `log10 u_* in [165.208917197, 165.208917198]`, `u_* ~ 1.617e165`. The ratio at `u=10^100` is certified `<1` (`log R <= -59.06`), while at `u=10^166` it is certified `>1` (`log R >= 0.758`). This rigorously confirms the campaign warning that finite checks at `u=10^100` mislead for `alpha<1`, and fixes the exact scale of the crossing.
2. **Certified constant/threshold catalog (`PROVED`).** Using outward-rounded `Fraction` interval arithmetic with explicit series tails (Machin `arctan`, `atanh`, adaptive truncation): `pi` width `<1e-30`; `c_G=0.371511006688571...`, `c_*=0.0581738994432112...`, `A_L(3)=0.408146557323525...`, `B_L(3)=0.0639105608080548...`, `A_L(13)=0.952906917895741...`, `B_L(13)=0.149213105997897...` each certified to `<1e-15`; exact rational `8 beta_0=11/3`, `32 beta_1=17/3`, `gamma_2=51/121`. Certified root brackets: T1 `log10 U*` L=3 `[30.032242401,30.032242402]`, L=13 `[29.793446953,29.793446954]`; T5 `log10 u` `=70.8955908697...`; tube pinch L=3 `log10 U_crit=29.8370698751...`.
3. **Clean-room exact-algebra replication (`PROVED` / model-class `COUNTEREXAMPLE`).** `verify_f2.py` imports no sibling script and re-derives the campaign's key algebra independently: quadratic cohomology and sharp `C_a^+, Lip^+` bounds; unnormalized moving-coboundary model (`B=11/20`, normalization obstruction radius `1/4`, deviation vs `M=32` envelope `>1e20` at `u=10^100`); the explicit `C_v` bound on an 8-step rational orbit (`max|e|v^2=0.350314 <= C_v=29.86`, `max|theta|u=0.25`); Theorem M2 periodic affine-quadratic coboundary, block-drift unbounded partial sums, and bounded-primitive case; sharp Abel lemma (`2M/h` attained by extremal sequence); saturated transient model (`c_{2,k}-B_L=-2^{1-k}`, minimax `1` at `B_L-1`, partial sums `4(1-2^{-N})`, centered coboundary `a(delta)=-2delta`); rate classification (`alpha=1, beta=32` exact boundary; `alpha=2` absorbed; `alpha=0` fails every finite `M`).
4. **Reproducibility audit (`PROVED` artifact status).** All 16 C17 Python check scripts are stdlib-only by AST import scan (one local `import certify` in a debug helper only). Fresh isolated reruns: **all 16 exit 0 with 1068 PASS / 0 FAIL total**; a prior report completes 45/0 only under an extended budget (`53.9 s`, exact Fraction arithmetic). A prior report `checks.py` is 67/0; its `L10Core.lean` source text contains no code-level `sorry`/`axiom`/`native_decide`, and the saved `lean_stdout.txt` has 15 `#print axioms` lines all equal to `[propext, Classical.choice, Quot.sound]` with no `sorryAx`. A fresh Lean rebuild could not be reproduced in this environment (`lean --version` returns `no default toolchain configured`), so the Lean claim is verified from the recorded kernel log + source scan, not by an independent rebuild; configure Lean 4 and rerun `lean L10Core.lean` for full independent kernel confirmation.
5. **Audit / manifest gaps flagged.** At final audit snapshot, computation-bearing slots lacking `REPORT.md`: A prior report, a prior report, a prior report, a prior report, a prior report. A prior report's eight read-only corpus dependencies all exist and are hashed in `audit.json`; expected-absent path `research/raw/smith_ym_2026-11-09.txt` is absent. Campaign theorem DAG verified acyclic (17 nodes, 26 edges, critical path 5).
6. **Actual 4D SU(2) Wilson frontier unchanged (`OPEN`):** literal L10, physical-coordinate `(E1)`, stationary `(SI+)` and its asymptotic replacement, bounded moving coboundary, `B_eff<=B_L`/`=B_L`, Gaussian-orbit transient constancy, all named Smith/Balaban readings, mass gap, and existence. no breakthrough claim. All model-class statements are difference-equation/algebra results, not gauge-theory counterexamples.

## 1. Certified finite-threshold theorem for asymptotic `(SI+)`

**Setting (inherited from the campaign).** Under stationary `(NF2)` and `(L1)`, a tube-uniform defect `epsilon_k = c_{2,k}(R)-c_2(R)` contributes `epsilon_k/u_k` to the one-step `beta` expansion; the `M=32` normal-form remainder target is `O(u_k^{-2}(1+log u_k)^{32})`. Thus absorption is equivalent to boundedness of `epsilon_k u_k / (u_k^{-1}(1+log u_k)^{32}) = epsilon_k u_k^{2}(1+log u_k)^{-32}`; for the power-log family `epsilon_k = C u_k^{-alpha}(1+log u_k)^beta` the ratio is `C R_{alpha,beta,M}(u_k)` with
```
R_{alpha,beta,M}(u) = u^{1-alpha} (1 + log u)^{beta-M},     u > 1.
```

**Proposition F2.1 (crossing and absorption classification; `PROVED`).** Fix `M >= 0`, `0 < alpha < 1`. Write `z = log u`, `Delta = M - beta`.
(i) `log R(z) = (1-alpha) z - Delta log(1+z)`. If `beta >= M` (`Delta <= 0`), then `R` is strictly increasing on `(0,inf)` with unique root `u=1`; in particular for `beta=M`, `R=u^{1-alpha} > 1` for `u>1`, and for `beta>M`, `R -> infinity`.
(ii) If `beta < M` (`Delta > 0`), then `d/dz log R = [(1-alpha)(1+z)-Delta]/(1+z)` changes sign exactly once at `z_0 = Delta/(1-alpha) - 1 > 0`: `R` strictly decreases on `(0,z_0)`, attains a minimum `<1`, then strictly increases to `infinity`. Hence there is a unique `u_* > 1` with `R(u_*)=1`; `R(u) < 1` for `1 < u < u_*` and `R(u) > 1` for `u > u_*`. Equivalently, `epsilon_k` fails the `M=32` absorption test at all `u_k > u_*` (and for `C>1`, earlier), while it passes all finite `u_k < u_*`.
(iii) Boundary cases: `alpha=1` gives `R=(1+log u)^{beta-M}`, absorbed with `M` iff `beta <= M`; `alpha>1` gives `R -> 0`; `alpha<1` fails every finite `M` despite any finite set of checks below `u_*`.
*Proof.* Differentiate `log R`; the numerator is affine in `z`; `R(1)=1` and `log R(z) -> +infinity` when `1-alpha>0`. Monotonicity on each side of `z_0` gives uniqueness. ∎

**Corollary F2.2 (certified critical root; `PROVED`/certified computation).** For `alpha=1/2, beta=0, M=32`, `z_* = log u_*` solves `z = 64 log(1+z)`; `z_* > 63` and `f(z)=z-64 log(1+z)` is strictly increasing there. `verify_f2.py` evaluates rigorous `Fraction` intervals for `log` at rational endpoints and certifies:
```
z_* in [380.407589968, 380.407589969]   (width < 1e-10)
log10 u_* in [165.208917197, 165.208917198],   u_* ~ 1.617e165,
log R(10^100) <= -59.0639 < 0,     log R(10^166) >= 0.7583 > 0.
```
Thus the claim "`alpha=1/2` eventually exceeds around `10^165`" is now a certified inequality with an explicit bracket, and any verification stopping at `u=10^100` (where the ratio is `< 2.4e-26`) cannot detect the eventual failure.

**Certified threshold catalog (all rational interval brackets, `verify_f2.log`):**

| Quantity (equation in `z=log u`) | Certified bracket / value |
|---|---|
| `pi` (Machin) | `3.1415926535897932384626433832795` within `1e-30` |
| `c_G=11/(3pi^2)`, `c_*=17/(3pi^4)` | `0.371511006688571...`, `0.0581738994432112...` (each `<1e-15`) |
| `A_L(3), B_L(3)` | `0.408146557323525...`, `0.0639105608080548...` (`<1e-15`) |
| `A_L(13), B_L(13)` | `0.952906917895741...`, `0.149213105997897...` (`<1e-15`) |
| T1 L=3: `32 log(1+z)-2z=log(A_L(3)/4)` | `z in [69.1517936636,69.1517936637]`, `log10 U* = 30.0322424018...` |
| T1 L=13: same with `A_L(13)` | `z in [68.6019468238,68.6019468239]`, `log10 U* = 29.7934469534...` |
| T5: `z=32 log(1+z)` | `z in [163.2431306957,163.2431306958]`, `log10 u = 70.8955908697...` |
| pinch L=3: `log(A_L/2)+2z=log((1+z)^32+2)` | `log10 U_crit = 29.8370698751...` |
| absorption `alpha=1/2, M=32`: `z=64 log(1+z)` | `z in [380.407589968,380.407589969]`, `log10 u = 165.208917197...` |

The interval arithmetic uses exact `Fraction` endpoints, explicit alternating-series tails for `arctan`, all-positive `atanh` series with geometric tail bounds for `log`, and sign certification at rational bracket endpoints; floating/decimal arithmetic is used only to pick a nearby bracket and display text. Hence the displayed brackets are rigorous, not numerical estimates.

## 2. Independent exact-algebra replication (`verify_f2.py` S2, 56/56 PASS)

Imports only stdlib (`fractions`, `decimal`, `math`, `sys`); no sibling code executed or imported.

- **Cohomology and sharp constants.** For `a(d) = -ell d/(1-lambda) - Q d^2/(1-lambda^2)`, exact identity `a(lambda d)-a(d)=ell d+Q d^2` verified at five rational points; `C_a^+ = |ell| r/(1-lambda)+|Q|r^2/(1-lambda^2)` and `Lip^+ = |ell|/(1-lambda)+2|Q|r/(1-lambda^2)` verified valid and attained at `+r` for positive `ell,Q`; nonlinear contraction finite telescoping identity exact.
- **Moving coboundary / normalization.** Alternating model `B_even=3/10`, `B_odd=4/5`, `B=11/20`, `a_k(d)=alpha_k - d/2` (`alpha_0=0, alpha_1=-1/4`) solves `a_{k+1}(q d)-a_k(d)=c_k(d)-B` exactly over 12 steps; normalization `a_k(0)=0` leaves minimax radius `1/4`; `1/4` exceeds the `u^{-1}(1+log u)^32` envelope at `u=10^100` by `>1e20`.
- **Theorem M1 residual bound.** On an 8-step rational orbit with `A=2/5`, `B=11/20`, `Psi=1/(2u)`, alternating quadratic `c_k`, exact coboundary tolerance `|theta_k|<=C_theta/u` (`C_theta=1/4`) and `|e_k|<=C_v/v_k^2` with the stated `C_v` formula evaluated at `C_v=29.86`; observed exact-rational maximum `|e_k|v_k^2=0.350314 < 29.86`, `max|theta_k|u_k=0.25`.
- **Theorem M2 exact classification.** Periodic affine-quadratic coefficients solved in closed form (`beta_0 = -(ell_0+lambda ell_1)/(1-lambda^2)`, `gamma_0 = -(q_0+lambda^2 q_1)/(1-lambda^4)`) and verified for `lambda=1/3`; bounded primitive `alpha_k=S_k` has `max|S_k|=3/20`; block-drift partial sums equal `M_j=2^{j+2}` at plus-block ends and pair sums vanish; unbounded centered partial sums shown.
- **Sharp Abel lemma.** `sum_{j<N} epsilon_j/v_j = E_N/v_{N-1} - sum_{j=1}^{N-1} E_j(1/v_j-1/v_{j-1})`, bound `<= 2M/v_{N-1}-M/v_0 <= 2M/h` verified on 12 rational sequences; equality attained by `epsilon_0=-M`, `epsilon_{N-1}=2M`, others `0`, so `2M` is optimal.
- **Saturated `B_eff=B_L` transient.** `R_k=2(1-2^{-k})`, `c_{2,k}-B_L=-2^{1-k}`, partial sums `4(1-2^{-N})<4`, minimax `1` at `B_L-1` (lower bound `max(|b|,|b+2|)>=1`), centered orbit constant with `a(d)=-2d`; averaged `4/h` sharp.
- **Rate signs.** `alpha=1,beta=32` is the exact boundary; `beta=33` grows; `alpha=2` absorbed; `alpha=0` fails every finite `M` along shooting.

These independently replicate the model-class algebra of the C17 synthesis (a prior report) without sharing code or relying on the synthesis check script's implementation.

## 3. Campaign reproducibility audit (`audit_c17.py`)

Fresh isolated reruns (cwd under `the working archive<slot>/`; prior reports only redirected their `__file__`-relative output writes into this slot, logic unchanged):

| Slot | Script | Fresh result | Saved matches? |
|---|---|---|---|
| a prior report | `checks.py` | 126 PASS / 0 FAIL | yes (`checks.log`, `run.txt`) |
| a prior report | `checks.py` | 28 / 0 | yes |
| a prior report | `checks.py` | 122 / 0 | yes |
| a prior report | `checks.py` | 47 / 0 | yes |
| a prior report | `checks.py` | 124 / 0 | yes |
| a prior report | `checks.py` | 45 / 0 | yes |
| a prior report | `certify.py` | 45 / 0 (`fresh/a prior report.out`; >25 s, exact Fractions) | yes (`certify.log`) |
| a prior report | `checks.py` | 56 / 0 | yes |
| a prior report | `checks.py` | 39 / 0 | yes |
| a prior report | `checks.py` | 86 / 0 | yes |
| a prior report | `checks.py` | 83 / 0 | yes |
| a prior report | `checks.py` | 49 / 0 | yes |
| a prior report | `checks.py` | 67 / 0 | yes |
| a prior report | `checks.py` | 40 / 0 | yes |
| a prior report | `checks.py` | 67 PASS / 0 FAIL | yes (`checks.log`, `checks_run.out`) |
| a prior report | `checks.py` | 44 / 0 | yes |

**Requirements/flags.**
- **Pure stdlib:** all 16 check scripts import only Python stdlib modules (AST audit); `debug.py` imports local sibling `certify`, not a third-party dependency.
- **a prior report speed:** stdlib-only and exact, but its `Fraction` `atanh(1/3)` with 120 terms makes a full rerun take ~54 s (`45 PASS` within the 150 s audit budget). Our `verify_f2.py` independently recertifies its constants and tube pinch in ~6 s with adaptive tails.
- **a prior report Lean/check status:** `checks.py` passes 67/67 in the final snapshot and matches its saved log. `L10Core.lean` imports only `Init`, has no code-level `sorry`/`axiom`/`native_decide`, and slurps 15 `#print axioms` lines in `lean_stdout.txt`, all `[propext, Classical.choice, Quot.sound]` with no `sorryAx`. Independent kernel rebuild was not possible here because `lean --version` fails with `no default toolchain configured`; solution is to configure Lean 4 (`elan default stable`) and run `lean L10Core.lean`.
- **Missing reports at snapshot:** A prior report, a prior report, a prior report, a prior report, a prior report have computation artifacts but no `REPORT.md` in the final audit snapshot; consumers should rely on their scripts/outputs only with that caveat.
- **Corpus dependency:** A prior report reads eight repository files (hashed in `audit.json`; all present) and confirms the known stale path `research/raw/smith_ym_2026-11-09.txt` is absent.
- **Manifest:** `audit.json` holds SHA-256 hashes and sizes for every file across all 17 C17 slots at snapshot, all fresh summaries, saved vs fresh comparison, imports, Lean probe, external dependencies, and DAG data.

## 4. Dependency DAG and consumer bridge

A prior report's conditional chain remains the public bridge: named Smith/Balaban readings `(B1-B3(d), B5', F1-lin, CH2, OC)` feed the local lemma `L_min`; stationary `(SI+)` or its tube-uniform asymptotic replacement `(SI+)_as^{32}` (or bounded moving coboundary) plus `L_min` (`L0s/L0m,L1,L2,L3`) gives CFN and Fatou/barrier `(T1)` containment for `B_eff<=B_L`, `(T2)` two-sided window for `B_eff=B_L`; raw-coordinate `(T3)/(E1)` additionally needs the transient clause. The 17-node, 26-edge DAG is acyclic with topological order length 17 and critical path 5 (`audit.json.dag`). Open roots: all actual-Wilson inputs (`(SI+)`/moving coboundary, `B_eff`, transient constancy, named readings, localized `(LL1)`), and the Lean kernel status above. This F2 package supplies certified thresholds and exact-algebra replication downstream to a prior report and to C16/C18 existence-chain consumers; it does not close any actual-Wilson input.

## 5. Exact status labels

- **PROVED:** Proposition F2.1 monotonicity/crossing theorem; Corollary F2.2 certified root brackets and ratio signs; all `Fraction` interval constants/threshold brackets in `verify_f2.log` (56 checks); exact-rational model-class identities replicated in S2; audit/DAG/hash facts.
- **PROVED-CONDITIONAL:** inherited C17 transfer `named readings + (SI+)/(SI+)_as^{32}/bounded moving coboundary + L_min + (L3) => (T1)/(T2)` (verified as dependency structure only; not re-derived from Smith/Balaban sources here).
- **COUNTEREXAMPLE (model class only):** alternating `theta_k` stationary/raw-coordinate failures; normalization `a_k(0)=0` obstruction; tube-uniform `N_k` counterexample; block-drift unbounded primitive; saturated `B_eff=B_L` transient defeating pointwise physical-coordinate `(E1)` for every fixed `B`; finite-`u` naive check at `10^100` for `alpha=1/2`.
- **NUMERICAL:** display values/timings and the audit-snapshot counts; no numerical value is used as a substitute for an interval proof in S0/S1.
- **OPEN:** actual 4D SU(2) Wilson literal L10, `(E1)`, `(SI+)`/asymptotic replacement, `B_eff<=B_L`/`=B_L`, Gaussian-orbit transient condition, named readings, mass gap, existence; a prior report Lean status relies on its recorded kernel axiom log (15 clean declarations) and awaits an independent rebuild with a configured Lean 4 toolchain.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
