# Integrator card

- **Role:** Formalization/Reproducibility 1, Campaign C09.
- **Exact claims and labels:**
  1. **Degree-2 link-matching theorem (`PROVED`, general + finite certificate).** For a degree-2 link with incident sheet numbers `k1,k2`, the coloured-corner admissible matching count is `nadm(k,k)=k!` and `nadm(k1,k2)=0` for `k1≠k2`; with `m=(k1+k2)/2` and total corners even, `L(k,k)=2^k/(k+1)`. Certified exhaustively for `1≤k,l≤40` by an independent exact recursion, and proved for all `k` in Lean.
  2. **Seam-link counterexample (`COUNTEREXAMPLE` to a global degree-2 per-plaquette factor).** Exact matching enumeration gives `nadm(2,2,2)=8`, `L(2,2,2)=8/3`, and `(8/3)^2 > (4/3)^3`.
  3. **Unweighted multi-sheet entropy (`PROVED` exact finite + induction).** `N_k=12(k!)^12((k-1)!)^6`; exact witness `N_4=20446719959719867318272 > 3·5^23=35762786865234375`; exact ratio `N_{k+1}/N_k=(k+1)^12 k^6 > 5^6` for `k≥4`; induction gives `N_k > 3·5^(6k-1)` for all `k≥4` (Lean). Using `k! ≥ (k/3)^k` (proof below), `N_k^(1/(6k)) ≥ 12^(1/(6k)) (k/3)^2 ((k-1)/3)^((k-1)/k) → ∞`, so no unweighted exponential count bound exists.
  4. **Certified degree-2 multi-sheet tail (`PROVED` exact rational arithmetic).** Independent exact `Fraction` Bessel enclosures and certified tail give `Σ_{k=2}^{24} h_k = 0.0284622410123…`, `5Σh = 0.142311205… < 1`, and `B_deg2 = 1.538812106142×10^-5 < 1.54×10^-5` at `β=539/1000` (matches the inherited `1.538812106×10^-5`). This certifies only the embedded all-degree-2 sector.
  5. **78-cube graph / polynomial / Sturm core (`PROVED` exact integer/rational arithmetic).** Reconstructed graph: 78 vertices, 1062 edges, degrees `{22:12,24:48,34:6,42:12}`; exact independence polynomial `P_78(w)=1+78w+1941w^2+19624w^3+88479w^4+183258w^5+170107w^6+62136w^7+7332w^8` (532,956 sets); exact rational Sturm chain proves all 8 roots of `P_78(-t)` are simple positive, isolating `r_min∈[0.02419025249351048, 0.02419025249351137]`; exact Bessel enclosure at `β=2.2` gives `4u(2.2)^6 ≥ 0.040165820 > r_min`.
  6. **Lean 4 core (`PROVED`, no sorry).** `lean/C09Core.lean` proves `match2_offdiag`, `match2_diag`, `degree2_link_weight_cross`, `N_succ`, `N4_exact`, and `entropy_lower`; compiles on `leanprover/lean4:v4.37.0-rc2` with only standard axioms (`propext`, `Classical.choice`, `Quot.sound`; see `lean/compile.log`). No Mathlib import.
- **Scope:** fixed-coupling 4D SU(2) strong-coupling polymer/sheet combinatorics, exact rational arithmetic, and a finite formal-profile core only. **No actual 4D SU(2) Wilson weak-coupling, mass-gap, crossover, or continuum claim is made.** The full weighted seam/mixed-`k` multi-sheet all-order tail, finite shell completeness, crossover, and actual-Wilson `E`/mass gap remain `OPEN`.
- **Constants:** `β=539/1000`; `N_4=20446719959719867318272`; `3·5^23=35762786865234375`; `Σ h_{2..24}=0.0284622410123…`; `B_deg2≤1.54×10^-5` (exact `1.538812106142×10^-5`); `P_78` coefficients as above; `r_min` bracket `[0.02419025249351048,0.02419025249351137]`; `β=2.2`: `u≥0.464479025`, `w_cube=4u^6≥0.040165820`.
- **Files:** `CLAIM.md`, `certify.py`, `CERTIFICATE.json`, `certify.log`, `certify_stdout.log`, `audit.py`, `AUDIT.json`, `audit.log`, `lean/C09Core.lean`, `lean/compile.log`, `REPORT.md`, `STATUS.md`.
- **One-line public summary:** An independently replayable exact rational/finite certificate and a no-sorry Lean 4 core for the degree-2 link-matching identity, multi-sheet entropy growth, certified degree-2 Bessel tail bound, and 78-cube Sturm data in strong-coupling SU(2) polymer positivity.
- **Opening exploited:** Prior-wave exact degree-2 link-matching lemma and `B_deg2` certificate; the unweighted cube-family entropy counterexample `N_k=12(k!)^12((k-1)!)^6`; and the exact Bessel/cap/78-cube polynomial-Sturm arithmetic core.
- **Ledger item moved:** **C09-L3** (exact multi-sheet entropy/amplitude enumeration and link-matching; primary: finite/algebraic core formalized and machine-checked) and **C09-L6** (exact cube/link/graph polynomial/Sturm enumeration and certified tail majorants; co-primary: independent rational certificate for the degree-2 tail majorant and `P_78`/Sturm core). C09-L2 is touched only through certified local-profile arithmetic inputs, not a positivity-ceiling break.

---

# Machine-checkable rational core and Lean 4 formalization for C09

## 1. Opening → result → ledger change

| Opening / seed | Result delivered here | Ledger status change |
|---|---|---|
| Prior-wave degree-2 link-matching certificate: exact `L(k,k)=2^k/(k+1)`; degree-2 tail `B_deg2≤1.538812106e-5` | General combinatorial identity proved and Lean-checked for all `k`; independent exact recursion checks `1≤k,l≤40`; exact seam value `L(2,2,2)=8/3`; independent exact `Fraction` Bessel/tail certificate `B_deg2≤1.54e-5` | C09-L3 and C09-L6 move from prose arithmetic to independently replayable certificate + Lean theorem core; residual all-order tail still OPEN |
| Prior-wave unweighted entropy counterexample `N_k=12(k!)^12((k-1)!)^6`, `N_4>3·5^23` | Exact integer witness, exact successor ratio, Lean proof `N_k>3·5^(6k-1)` for all `k≥4`, and superexponential root lower bound | C09-L3 finite/algebraic core `PROVED`/machine-checked |
| Prior-wave 78-cube graph, `P_78`, Sturm roots, corrected counts, and exact rational certificate style | Independent reconstruction + exact Sturm chain + root isolation + crossover `β=2.2` enclosure; statement-fidelity/axiom audit | C09-L6 arithmetic certificate `PROVED`; no claim on unresolved finite shell completeness or full tail |

**Explicit statement:** this does **not** prove an actual 4D SU(2) Wilson mass gap, crossover, or continuum result, nor does it close the full weighted multi-sheet tail (seam/mixed-`k`/degree 3-6 links remain open). It closes the defensible rational/finite/algebraic core and makes the inherited arithmetic independently checkable.

## 2. Certified claims and proof details

### 2.1 Degree-2 link matching and seam anomaly (C09-L3; `PROVED` + finite certificate)

At a link incident to sheet corners with multiplicities `k_1,…,k_r`, let `nadm(k)` be the number of perfect matchings of coloured corners with no same-colour pair; for total `2m=Σk_i`, the exact link weight is `L(k)=2^m/(m+1)! · nadm(k)`.

- **Degree 2:** all matched pairs must join different colours, so `nadm(k_1,k_2)=0` unless `k_1=k_2=k`; then a matching is a bijection between the `k` corners of colour 1 and the `k` corners of colour 2, giving `nadm(k,k)=k!`. With `m=k`,
  `L(k,k)=2^k/(k+1)! · k! = 2^k/(k+1)`.
  `certify.py` independently evaluates the recurrence `nadm(counts)=Σ_j counts[j]·nadm(counts with one corner of colour 0 and one of colour j removed)` for `1≤k,l≤40` and checks `nadm(k,l)=k!·[k=l]` and `L(k,l)=(2^k/(k+1))·[k=l]`.
  Lean proves `match2_offdiag : k≠l → match2 k l=0`, `match2_diag : match2 k k = fact k`, and the cross-multiplied identity `match2 k k * 2^k * (k+1) = 2^k * fact(k+1)` for every `k`.
- **Seam anomaly:** exact enumeration gives `nadm(2,2,2)=8`, and with `m=3`, `L(2,2,2)=2^3/4!·8=8/3`. Since `(8/3)^2 > (4/3)^3`, the degree-2 per-plaquette factor `(2^k/(k+1))^2` cannot be used globally at degree-3 seam links. Full small-vector table is in `CERTIFICATE.json` (`link_matching.seam_table`).

### 2.2 Unweighted multi-sheet entropy (C09-L3; `PROVED`)

For the unit-cube support with sheet number `k` on all six faces, a `k`-cycle monodromy on each face and arbitrary admissible link pairings, the number of connected closed components through a fixed link is `N_k=12(k!)^12((k-1)!)^6` with `F=6k`.

- Exact witness: `N_4=20446719959719867318272 > 3·5^23=35762786865234375` (checked as exact integers and in Lean as `N4_exact`).
- Exact ratio for `k≥1`: `N_{k+1}/N_k=(k+1)^12 k^6`. For `k≥4` this is `>5^6`, so induction from `k=4` proves `N_k>3·5^(6k-1)` for every `k≥4`; Lean proves `entropy_lower`.
- Superexponential growth: `k!≥(k/3)^k` for all `k≥1` (base `k=1`; step `(k+1)!=(k+1)k!≥(k+1)(k/3)^k`, and `(k+1)(k/3)^k/((k+1)/3)^{k+1}=3(3k/(k+1))^k≥3≥1`). Hence for `k≥2`,
  `N_k ≥ 12(k/3)^{12k}((k-1)/3)^{6(k-1)}`, so
  `N_k^{1/(6k)} ≥ 12^{1/(6k)}(k/3)^2((k-1)/3)^{(k-1)/k} → ∞`.
  `certify.py` checks the factorial inequality exactly for `k≤300`; the argument above covers all `k`.
- Consequently **no** all-order multi-sheet tail built from the unweighted count `3·5^{F-1}` (or any finite-`μ` exponential count bound) can converge at any coupling. This is a `COUNTEREXAMPLE` to unweighted count-only tails, not to a weighted tail.

### 2.3 Certified degree-2 multi-sheet tail (C09-L6; `PROVED` exact rational arithmetic)

`certify.py` implements exact `Fraction` Bessel series enclosures with a geometric tail bound (`I_n(z)=Σ (z/2)^{2m+n}/(m!(m+n)!)`; upper tail `term_{M+1}/(1-r)` with exact `r<1/2`) and, independently of the inherited code, recomputes:

- `I_1(0.539)` rational enclosure; for `k=2..24`, `ρ_hi(k)=(k+1)(I_{k+1}^{hi}/I_1^{lo})(2k-1)!!/(k!2^k)`, `h_hi(k)=ρ_hi(k)(2^k/(k+1))^2`, and verifies `5h_hi(k)<1`.
- `Σ_{k=2}^{24} h_k = 0.0284622410123…`, `5Σh=0.142311205…<1`.
- Tail `k≥25`: with `x=β/2`, `t_k=2·4^k·x^{k+1}/((k+1)!(k+1)I_1^{lo})`, verifies `h_k≤t_k`, `r=t_{k+1}/t_k≤4x(k+1)/(k+2)^2|_{k=25}<1/2`, `5t_{25}<1/2`, and bounds `Σ_{k≥25}(5h_k)^6/(1-5h_k)` by `(5t_{25})^6/((1-r^6)(1-5t_{25}))`.
- Total `B_deg2=(24/5)(body+tail)=1.538812106142×10^-5 < 1.54×10^-5` (asserted exact rational inequality), reproducing the inherited printed `1.538812106×10^-5` and `0.0284622410123`.

Scope: this is the embedded all-degree-2 sector only; mixed/seam supports are not covered. It is a certified tail majorant check for that sector, not a new all-order theorem.

### 2.4 78-cube graph, independence polynomial, Sturm, crossover obstruction (C09-L6; `PROVED` arithmetic)

`certify.py` rebuilds the 78 neighbours of the unit cube through a fixed link in `Z^4` (12 link-sharing and 60 single-link neighbours), verifies `1062` edges and degree histogram `{22:12,24:48,34:6,42:12}`, computes the exact independence polynomial by deletion/contraction with memoization, and checks against the inherited coefficients:
`P_78=1+78w+1941w^2+19624w^3+88479w^4+183258w^5+170107w^6+62136w^7+7332w^8`, total `532956` independent sets.

For `Q(t)=P_78(-t)`, an exact rational Sturm chain (degree 8, constant nonzero last remainder → squarefree) has `V(0^+)-V(+∞)=8`, so all 8 roots are simple and positive (all `P_78` roots negative). Sturm counts at `lo=2419025249351048/10^17`, `hi=2419025249351137/10^17` give `0` roots in `(0,lo)` and `1` in `(lo,hi)`, isolating `r_min∈[lo,hi]`, midpoint `0.024190252493511`. At `β=2.2`, exact Bessel interval arithmetic gives `u=I_2/I_1≥0.464479025`, hence `w_cube=4u^6≥0.040165820 > hi`, certifying the local-method failure at the crossover coupling.

## 3. Lean 4 formalization and axiom/sorry audit

`lean/C09Core.lean` imports only `Std` (no Mathlib) and defines `fact`, `match2`, `N`. It proves:

- `match2_offdiag`, `match2_diag`, `degree2_link_weight_cross` (all `k`);
- `N_succ` (exact one-step ratio for `k≥1`), `N4_exact` (exact integer witness), `entropy_lower` (`N k > 3·5^(6k-1)` for all `k≥4`; induction with `entropy_factor_ge`).

Compilation on `leanprover/lean4:v4.37.0-rc2` is recorded in `lean/compile.log`; `audit.py` strips comments and checks the code contains no `sorry`, `axiom`, `admit`, `native_decide`, or `ofReduceBool`, and verifies the `#print axioms` lines list only `[propext]`, `[propext, Classical.choice, Quot.sound]`, or no axioms (no `sorryAx`). `AUDIT.json` records all 38 statement-fidelity checks (audit log `SUMMARY: AUDIT PASS`) against the seed reports and their line numbers.

## 4. Statement fidelity and errata handling

- `audit.py` confirms the inherited constants quoted in `CERTIFICATE.json` appear in the seed reports: `B_deg2≤1.538812106e-5`, `Σh=0.0284622410123`, `L(2,2,2)=8/3`, `N_4=20446719959719867318272`, `N_k=12(k!)^12((k-1)!)^6`, 78-cube `1062` edges, `P_78`, corrected counts `(80,2728)`, and the `0.55615` arithmetic certificate context.
- The corrected counts `N_p(12,16)=(80,2728)` are noted as the inherited reconciled values; this work does not re-enumerate supports or claim `(FC≤16)`/`S24` completeness. No inherited overclaim is repeated: the degree-2 identity is not claimed for seam links, and the `B_deg2` bound is explicitly sector-scoped.
- No external source or unlicensed material is used; all computations are pure Python 3 stdlib and Lean 4 core.

## 5. Reproduction

From the work directory (all outputs regenerate in place; pure stdlib):

```sh
python3 certify.py                 # -> CERTIFICATE.json, certify.log, stdout summary
python3 audit.py                   # -> AUDIT.json (statement fidelity + Lean hygiene)
# Lean compile (project toolchain leanprover/lean4:v4.37.0-rc2, no Mathlib needed):
lean lean/C09Core.lean > lean/compile.log 2>&1
```

Files: `CLAIM.md` (claim written first), `certify.py`, `CERTIFICATE.json`, `certify.log`, `certify_stdout.log`, `audit.py`, `AUDIT.json`, `audit.log`, `lean/C09Core.lean`, `lean/compile.log`, `REPORT.md`, `STATUS.md`.

**Final labels (stated once):** degree-2 link matching, seam `L(2,2,2)=8/3`, unweighted entropy witness/induction/superexponential bound, Lean theorems: `PROVED`; unweighted count-only tails: `COUNTEREXAMPLE`; degree-2 `B_deg2` rational tail and 78-cube/Sturm/crossover arithmetic: `PROVED` (finite/rational arithmetic); full weighted seam/mixed-`k` all-order tail, finite shell completeness, actual 4D SU(2) Wilson weak-coupling/crossover/mass gap: `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
