# Integrator card

- **Role:** Formalization/Reproducibility 1 (F1), campaign on strong-coupling polymer positivity and crossover.
- **Exact claims / labels:**
  1. **No-sorry Lean 4 rational/algebraic core - `PROVED` (machine-checked, 22 theorems, zero `sorry`).** `lean/PolymerPositivityCore.lean` imports only Lean's standard library (no Mathlib), compiles under `leanprover/lean4:v4.37.0-rc2` with exit 0, and prints axioms for every theorem: no `sorryAx`, no `Lean.ofReduceBool`, and every nonempty axiom set is a subset of `{propext, Classical.choice, Quot.sound}`. New content: the degree-3 matching recurrence `match3` and closed form `nadm3` agree on the finite box `0≤a,b,c≤8` (`512` cases by kernel `decide`); exact seam weight cross-identities `L(2,2,2)=8/3` and `(8/3)^2>(4/3)^3`; the all-order seam-ratio polynomial `P(t)=16[(2t+1)(2t+3)]^3-[(3t+2)(3t+3)(3t+4)]^2` satisfies `P(1+u)=9900+37980u+56439u^2+42352u^3+17094u^4+3540u^5+295u^6` and hence `P(t)>0` for every `t≥1` (algebraic core of `R(t+1)/R(t)>2` and `R(t)≥√3·2^{t-1}→∞`); exact re-centered Rouché inequalities `2P_78(3/100)>P_78(41/1000)` and `2P_64(3/100)>P_64(41/1000)`; seven cross-multiplied F=18 two-doubled shell identities; and the final margin wrapper `149990/10^7<3/200`. The six inherited baseline theorems (degree-2 matching, entropy) are retained in the same standalone file.
  2. **Independent exact rational/finite certificate - `PROVED` (exact `int`/`Fraction` arithmetic, all assertions PASS).** `certify.py` reproduces, from definitions: the inclusion-exclusion and recurrence matching counts and degree-3 closed form for `1≤a,b,c≤8`; the seam table `L(1,1)=1, L(2,2)=4/3, L(1,1,2)=4/3, L(2,2,2)=8/3, L(1,2,3)=2, L(1,1,4)=0, L(2,2,2,2)=8, L((2)^6)=4832/63, L(3,3)=2, L(4,4)=16/5`; all positive coefficients of `P(1+u)`; exact `R(t)^2` for `t=1..8` with `R(1)^2=3` and `R(t+1)^2>4R(t)^2`; the 78-cube compatibility graph (`78` vertices, `1062` edges, degrees `{22:12,24:48,34:6,42:12}`) and `2^4` torus graph (`64` vertices, `1344` edges, `42`-regular), their exact independence polynomials `P_78` and `P_64`, exact Sturm chains proving 8 simple positive roots of `P_78(-t)` with `r_min∈[2419025249351048/10^17, 2419025249351137/10^17]`, exact Bessel enclosure `w_cube(2.2)∈(0.0401658,0.0401659)`, and exact Rouché Fractions `2P_78(3/100)=14232486327819613/1250000000000000 > P_78(41/1000)=2271349743245253859182793/250000000000000000000000` and `2P_64(3/100)=5551267/781250 > P_64(41/1000)=75398016327/15625000000` with `|w_cube(2.2)-0.03|<0.010166<0.011`.
  3. **Cancellation-corrected conditional tail and exact `R_caps18^two` Bessel bracket - `PROVED` exact arithmetic; `PROVED-CONDITIONAL` on the named tree/finite/tail hypotheses.** The certificate reproduces both the earlier reconciliation row (`total=0.014998990690`, margin `1.00931e-6`, which omits the `1.551396e-9` caps16+18 correction) and the all-known-terms row at `β_W=55615/100000`, `F_s=3/200`, `q_s=1001/1000` with corrected `N_p(12,16)=(80,2728)`, caps12+16+18 and `R_n11`: `total=0.014998992241`, margin `1.007758617e-6`. It then inserts an exact outward Bessel enclosure of the F=18 two-doubled shell `R_caps18^two=a1^2 u^14 q_eff^16[(7362320/81)Ψ^28+(646816/81)Ψ^29]`: `R_caps18^two` has exact lower/upper Fractions in `CERTIFICATE.json` with upper bound `2.916579516385903e-11 < 3×10^-11`. The re-decided all-known-terms total is `0.014998992270549` and the margin is **`1.007729451e-6 > 0`** (drop from the caps/R_n11-complete margin equals the `R_caps18^two` upper bound exactly). The exact tail majorant is conditional on the inherited tree/finite/tail package and quoted shells; residual F=18 `k≥3`/mixed sectors and finite-shell completeness remain `OPEN`.
  4. **Statement-fidelity, axiom, and certificate audit - `PROVED` audit, 129/129 checks PASS.** `audit.py` verifies all certificate values and exact inequalities, line-locks the quoted constants against the archived seed reports and check logs, confirms Lean source hygiene (no `sorry`, `axiom`, `admit`, `native_decide`, `ofReduceBool`), checks all 22 theorem names appear in the `#print axioms` transcript, and confirms every recorded axiom set is empty or a subset of the three standard Lean axioms. It records one inherited erratum: the `0.014998990690`/`1.00931e-6` row omits caps16+18 `=1.551396e-9`; the all-known-terms row is `0.014998992241`/`1.007758617e-6` before the two-doubled term.
- **Scope:** fixed-coupling 4D SU(2) strong-coupling polymer/sheet/link combinatorics, finite graph polynomials, exact Sturm/Rouché/Bessel/Fraction arithmetic, and a Lean formal core only. No actual 4D SU(2) Wilson weak-coupling, tuned-box, crossover, continuum existence, mass-gap, or Clay theorem is claimed; all actual-Wilson targets remain `OPEN`. Residual F=18 `k≥3`/mixed shells and the weighted all-order seam/mixed-`k` tail remain `OPEN`; any omitted shell above `1.00776e-6` kills the fixed-coupling witness.
- **Constants:** `β_W=55615/100000`; `F_s=3/200`; `q_s=1001/1000`; `u≈0.137279577500801` and `a1≈0.012643513434856` (exact outward brackets in `CERTIFICATE.json`); `x=0.144509753819…`; `R_n11=7.281583584e-6`; `caps16+18=1.551396e-9`; all-known-terms `total=0.014998992241`, margin `1.007758617e-6`; `R_caps18^two` exact Bessel bracket upper `2.916579516385903e-11`; total with two-doubled `0.014998992270549`, margin `1.007729451e-6`; seam values `L(2,2,2)=8/3`, `L(2,2,2,2)=8`, `L((2)^6)=4832/63`; `P(1+u)=(9900,37980,56439,42352,17094,3540,295)`; `R(1)^2=3`, `R(2)^2=720/49`; `P_78` coefficient list `(1,78,1941,19624,88479,183258,170107,62136,7332)` (532,956 independent sets); `P_64=(1,64,672,1024,448)` (2,209 independent sets); `r_min∈[2419025249351048/10^17,2419025249351137/10^17]`; `w_cube(2.2)∈(0.0401658,0.0401659)`; two-doubled shell `540` pairs (`108` full-disjoint, `336` full-shared, `96` near-shared), `1,019,904` states, per-support conn `1140976/81`, tot `18928`, through-link sum `889904/9`.
- **Files:** `CLAIM.md`, `certify.py`, `CERTIFICATE.json`, `certify.log`, `certify_stdout.log`, `audit.py`, `AUDIT.json`, `audit.log`, `audit_stdout.log`, `lean/PolymerPositivityCore.lean`, `lean/compile.log`, `REPORT.md`.
- **One-line public summary:** A no-sorry Lean 4 core compiles and an independent exact rational/Bessel/Sturm certificate checks the seam-ratio positivity theorem, degree-3 matching identities, re-centered Rouché disks for the 78-cube and torus graphs, and the F=18 two-doubled tail bracket that re-decides the corrected fixed-coupling margin to `1.007729451e-6 > 0`.
- **Opening exploited:** prior-wave rational/Lean certificate (degree-2 matching, unweighted entropy, `P_78`/Sturm, `B_deg2`), prior-wave seam-link algebra and positive ratio polynomial `P(1+u)`, prior-wave re-centered Rouché certificates for `P_78`/`P_64`, prior-wave F=18 two-doubled census arithmetic, and the corrected all-known-terms conditional witness (`R_n11` plus caps12+16+18) with its caps16+18 erratum.
- **Ledger item moved:** **exact cube/link/graph polynomial/Sturm enumeration and certified tail majorants** - formalizes the seam-link and Rouché polynomial core and F=18 two-doubled arithmetic in no-sorry Lean 4, and converts the previously pending exact `R_caps18^two` Bessel insertion at `β=0.55615` into a checked rational bound, re-deciding the corrected fixed-coupling margin to `1.007729451e-6 > 0` (with residual weighted seam/mixed-`k` tail and actual-Wilson targets still `OPEN`).

---

# Machine-checkable Lean core and exact certificate for strong-coupling polymer positivity

## 1. Opening → result → ledger change

| Opening / seed | Result delivered here | Ledger status change |
|---|---|---|
| Prior-wave Lean core (no Mathlib): degree-2 matching, unweighted entropy; prior-wave rational certificate for `B_deg2`, `P_78`, Sturm | New standalone no-sorry Lean file `lean/PolymerPositivityCore.lean` with 22 theorems and standard-or-empty axioms; new Lean theorems for degree-3 matching, seam weights, all-order ratio polynomial positivity `P(t)>0`, exact re-centered Rouché inequalities, two-doubled shell arithmetic, and margin wrapper; independent exact certificate `certify.py` | Cube/link graph polynomial and Sturm core moves from prior-wave formalization to a complete no-sorry machine-checked core covering the campaign's strongest rational/algebraic statements; no actual-Wilson inference |
| Prior-wave seam-link algebra: `nadm(a,b,c)=a!b!c!/(x!y!z!)`, `L(2,2,2)=8/3`, positive `P(1+u)` implying `R(t)≥√3·2^{t-1}→∞` | Degree-3 recurrence and closed form agreed on `0..8` cube in Lean; exact seam table recomputed; Lean proof of `P(1+u)` expansion and `P(t)>0` for all `t≥1`; exact Fractions `R(1)^2=3`, `R(t+1)^2>4R(t)^2` for `t=1..7` | Seam-link obstruction's algebraic core becomes machine-checked (`PROVED` finite/algebraic); positive all-order weighted seam tail remains `OPEN` |
| Prior-wave re-centered Rouché certificates for `P_78`, `P_64`; local-zero reinterpretation | Exact graphs reconstructed (`78`/`64` vertices, `1062`/`1344` edges), exact independence polynomials, exact Sturm bracket `r_min`, exact `w_cube(2.2)` Bessel enclosure, exact Rouché Fractions and `|w_cube-0.03|<0.011`; Rouché inequalities also proved in Lean by `decide` | Graph polynomial/Sturm/Rouché core `PROVED` in both Lean and exact Python certificate; infinite-volume analyticity remains `OPEN` |
| Prior-wave F=18 two-doubled census arithmetic; corrected fixed-coupling witness with `R_n11` and caps12+16+18; inherited caps16+18 omission in the `1.00931e-6` row | Certificate reproduces both the old `0.014998990690`/`1.00931e-6` row and the all-known-terms `0.014998992241`/`1.007758617e-6` row; exact Bessel bracket for `R_caps18^two` upper `2.916579516385903e-11`; re-decided total `0.014998992270549`, margin `1.007729451e-6>0`; Lean checks the margin wrapper; 129/129 audit PASS | Certified tail majorant core moves to an exact two-doubled-inclusive re-decision at `β=0.55615`; remaining F=18 `k≥3`/mixed shells, weighted seam tail and actual-Wilson targets stay `OPEN` |

**Explicit statement:** none of these results is an actual 4D SU(2) Wilson theorem. The certificate is conditional on the inherited tree inequality, finite-shell package and tail hypotheses; the weighted degree-aware all-order seam/mixed-`k` tail and finite-shell completeness remain open.

## 2. Lean 4 formalization and axiom/sorry audit

`lean/PolymerPositivityCore.lean` is standalone, imports only `Std`, and compiles under `leanprover/lean4:v4.37.0-rc2` (`lean/compile.log`, exit 0, no errors, no warnings). It contains 22 audited theorems:

- **Inherited baseline (retained):** `match2_offdiag`, `match2_diag`, `degree2_link_weight_cross`, `N_succ`, `N4_exact`, `entropy_lower`.
- **New degree-3/seam arithmetic:** `match3_closed_0_8` (inclusion-recurrence `match3` equals closed form `nadm3` for all `a,b,c∈{0,…,8}` by kernel `decide`), `match3_222`, `match3_123`, `seam_L222_cross`, `seam_L222_sq_gt_degree2_cube`.
- **New all-order polynomial positivity:** `P_shift` and `P_pos`: with `P(t)=16[(2t+1)(2t+3)]^3-[(3t+2)(3t+3)(3t+4)]^2`, `grind` proves `P(1+u)=9900+37980u+56439u^2+42352u^3+17094u^4+3540u^5+295u^6`; `omega` proves `0<P(1+u)` for every `u:ℕ`, hence `P_pos : 1≤t → 0<P(t)`. This is the algebraic positivity core of the seam-ratio step `R(t+1)/R(t)>2`.
- **New Rouché inequalities:** `P78h`, `P64h` (homogenized integer evaluations) and `rouche_P78`, `rouche_P64`, both proved by kernel `decide`:
  - `2·P78h(3,100)·1000^8 > P78h(41,1000)·100^8`,
  - `2·P64h(3,100)·1000^4 > P64h(41,1000)·100^4`.
- **New F=18 two-doubled arithmetic:** `two_doubled_counts`, `two_doubled_states`, `two_doubled_per_support_conn`, `two_doubled_per_support_tot`, `two_doubled_psi28_coeff`, `two_doubled_psi29_coeff`, `two_doubled_through_link_sum` - all cross-multiplied integer identities proved by kernel `decide`.
- **New final margin wrapper:** `certified_margin_positive : 149990·200 < 3·10^7`, proved by kernel `decide`; the exact rational certificate proves the two-doubled-inclusive total is below `149990/10^7 < 3/200`.

**Axiom audit (`lean/compile.log`):** 16 theorems have no axioms at all (including all `match3`, seam, Rouché, two-doubled and margin theorems); `match2_diag` and `degree2_link_weight_cross` use only `propext`; `match2_offdiag`, `N_succ`, `entropy_lower` and `P_pos` use `{propext, Classical.choice, Quot.sound}`. No `sorryAx`, no custom `axiom`, no `native_decide`, no `ofReduceBool`, no `admit` in source. `audit.py` strips comments before checking hygiene and confirms all 22 names appear in the `#print axioms` transcript with only standard axioms.

## 3. Exact rational/finite certificate (`certify.py`)

Pure Python 3 standard library, exact `int`/`fractions.Fraction`; floats are display only. `certify.py` exits 0 and writes `CERTIFICATE.json` with status `ALL ASSERTIONS PASS`.

### 3.1 Seam-link algebra and ratio obstruction

- Matching counts re-derived by a clean memoized recurrence, inclusion-exclusion and brute-force matchings agree on small profiles; degree-3 closed form agrees with inclusion-exclusion on all `1≤a,b,c≤8` (512 cases).
- Exact seam table: `L(1,1)=1`, `L(2,2)=4/3`, `L(1,1,2)=4/3`, `L(1,1,1,1)=2`, `L(2,2,2)=8/3`, `L(1,2,3)=2`, `L(1,1,4)=0`, `L(2,2,2,2)=8`, `L((2)^6)=4832/63`, `L(3,3)=2`, `L(4,4)=16/5`; `(8/3)^2>(4/3)^3`.
- `P(1+u)=9900+37980u+56439u^2+42352u^3+17094u^4+3540u^5+295u^6`, all coefficients positive; `R(1)^2=3`; exact `R(t)^2` for `t=1..8` satisfies `R(t+1)^2>4R(t)^2` (`R(2)^2=720/49`, `R(3)^2=700/9`, …, `R(8)^2=76139970192/190969`). Combined with the Lean `P_pos` proof this gives `R(t)≥√3·2^{t-1}→∞`.

### 3.2 Cube graphs, Sturm bracket, Rouché certificates and `w_cube(2.2)`

- **78-cube graph:** reconstructed from unit cubes through a fixed link; 78 vertices, 1062 edges, degree histogram `{22:12,24:48,34:6,42:12}`; exact independence polynomial `P_78=1+78w+1941w^2+19624w^3+88479w^4+183258w^5+170107w^6+62136w^7+7332w^8`, total 532,956 independent sets.
- **Sturm:** exact rational Sturm chain for `P_78(-t)` is square-free, has `V(0^+)−V(+∞)=8`, zero roots in `(0,2419/100000)`, and exactly one root in `(lo,hi)` with `lo=2419025249351048/10^17`, `hi=2419025249351137/10^17`, proving `r_min∈[lo,hi]` and `r_min>2419/100000`.
- **`2^4` torus graph:** 64 vertices, 1344 edges, 42-regular; `P_64=1+64w+672w^2+1024w^3+448w^4`, total 2,209 independent sets; exact Sturm count shows at least one real negative root in `(0,195/10000)`.
- **`β=2.2` Bessel enclosure:** outward rational series enclosures for `I_1,I_2` give `u=I_2/I_1` bracket and `w_cube=4u^6∈(0.0401658,0.0401659)`; `w_cube>hi` (exceeds `r_min`) and `w_cube<41/1000`.
- **Rouché at `w0=3/100`, `R=11/1000`:** exact Fractions
  - `2P_78(3/100)=14232486327819613/1250000000000000 > P_78(41/1000)=2271349743245253859182793/250000000000000000000000`;
  - `2P_64(3/100)=5551267/781250 > P_64(41/1000)=75398016327/15625000000`;
  - `|w_cube(2.2)-w0|<5083/500000<11/1000`. Both inequalities are also checked inside Lean.

### 3.3 F=18 two-doubled shell and exact `R_caps18^two` Bessel bracket

Accepted two-doubled class data: 540 pairs = 108 full-disjoint (`conn=16900/729`, `tot=36`, 1024 states), 336 full-shared (`7580/243`, `124/3`, 2560 states), 96 near-shared (`2788/243`, `12`, 512 states); total 1,019,904 states; per-support `conn=1140976/81`, `tot=18928`; through-link coefficients `C28=7362320/81`, `C29=646816/81`, sum `889904/9`. These identities are recomputed in `certify.py` and cross-multiplied in Lean.

For `β=55615/100000`, outward exact `I_1,I_2,I_3` enclosures give exact `u` and `a1` brackets; positive series terms yield the exact lower/upper enclosure of
`R_caps18^two = a1^2 u^14 q_eff^16 [(7362320/81)Ψ^28+(646816/81)Ψ^29]`
with `q_eff=1001/1000/(1-3/200)^2`, `Ψ=1/(1-(2/3)(3/200))`. Exact Fractions (in `CERTIFICATE.json`) satisfy `0 < R_two_lower ≤ R_two_upper`, and `R_two_upper = 2.916579516385903×10^-11 < 3×10^-11`.

### 3.4 Fixed-coupling tail rows and re-decided margin

At `β_W=55615/100000`, `F_s=3/200`, `q_s=1001/1000`, with corrected `N_p(12,16)=(80,2728)`, quoted `N_p(18,20,22)=(23508,80480,551408)`, `n≥24` tail and even `μ=5` tail:

- **Earlier reconciliation row (source-faithful reproduction):** `S_emb+R_base+R_caps12+R_n11+R_tail` gives `total=0.014998990689987…` (`0.014998990690`) and margin `1.009310013×10^-6` (`1.00931e-6`). This row omits `R_caps16+R_caps18`.
- **Exact omission:** `R_caps16+R_caps18=1.551395646×10^-9`, matching the `1.551396e-9` erratum.
- **All-known-terms row:** adding caps16 and caps18 gives `total=0.014998992241383…` (`0.014998992241`) and margin `1.007758617×10^-6` (`1.007758617e-6`), reproducing the corrected consumer row exactly (`R_n11=7.281583584e-6`).
- **Re-decision with `R_caps18^two`:** adding the exact Bessel upper bound `R_two_upper` gives `total=0.014998992270549…` and margin **`1.0077294512597845×10^-6 > 0`**; the margin drop equals `R_two_upper` exactly. The Lean wrapper checks `149990/10^7<3/200`; the Python certificate checks `total_with_two < 149990/10^7` exactly, hence margin `> 10^-6` (and exact margin `> 1007/10^9`).

No claim is made that this closes the weighted seam tail or other F=18 sectors; it closes the exact two-doubled Bessel insertion at `β=0.55615` and certifies the resulting conditional margin.

## 4. Statement fidelity, scope, and errata

- `audit.py` (129 checks, `AUDIT PASS`) line-locks quoted constants to archived seed reports and check logs: seam formula and `P(1+u)`, `P_78`/`P_64` and Rouché Fractions, `w_cube(2.2)`, two-doubled class values, `R_n11` and both tail rows (`0.014998990690`/`1.00931e-6` and `0.014998992241`/`1.007758617e-6`), and the `1.551396e-9` caps16+18 erratum.
- **Erratum recorded, not propagated:** the quoted `0.014998990690`/`1.00931e-6` row is exact for its stated inputs but omits caps16+18 `=1.551396e-9`; all-known-terms is `0.014998992241`/`1.007758617e-6`. This certificate reproduces both so downstream consumers can audit the difference.
- **Scope wall:** all results are fixed-coupling finite/rational/testbed statements (78-cube and `2^4` torus hard-core polynomials, finite seam/cap combinatorics, exact Bessel enclosures). Regular-tree/local criteria remain capped below crossover; infinite-volume analyticity, weighted all-order seam/mixed-`k` tail, residual F=18 `k≥3`/mixed sectors, finite-shell completeness, actual-Wilson `E`, `(H2)_diag`, mass gap, continuum and Clay remain `OPEN`.

## 5. Reproduction

Pure Python 3 standard library and Lean 4 core only (no Mathlib, no third-party packages, no network):

```sh
python3 certify.py
python3 audit.py
~/.elan/toolchains/leanprover--lean4---v4.37.0-rc2/bin/lean lean/PolymerPositivityCore.lean > lean/compile.log
```

Expected: `certify.py` → `SUMMARY: ALL ASSERTIONS PASS`; `audit.py` → `SUMMARY: AUDIT PASS (129 checks)`; Lean → exit 0 and `#print axioms` lines containing only standard axioms or no axioms.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
