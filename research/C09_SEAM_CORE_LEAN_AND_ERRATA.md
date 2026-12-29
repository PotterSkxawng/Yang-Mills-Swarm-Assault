# Integrator card

- **Role:** Formalization/Reproducibility 1, Campaign C09 (strong-coupling polymer positivity and crossover).
- **Exact claims and labels:**
  1. **Machine-checked Lean 4 core (`PROVED`, no sorry, standard axioms only).** A single no-Mathlib Lean 4 file proves: the degree-2 matching theorem `match2 k k = k!`, `match2 k l = 0` for `k≠l` and the cross-multiplied weight `L(k,k)=2^k/(k+1)`; the unweighted multi-sheet entropy bound `N_k > 3·5^(6k-1)` for all `k≥4` (`N_4=20446719959719867318272`); the **general degree-3 seam matching closed form** `nadm(a,b,c)=a!b!c!/(x!y!z!)` in cross-multiplied form for all `x,y,z` (`a=x+y, b=x+z, c=y+z`); the diagonal family `nadm(2r,r,r)=(2r)!`, the strict lower-triangular zeros `nadm(2r,j,j)=0` for `j<r`, and the cross-multiplied rational weight `L(2r,r,r)=2^(2r)/(2r+1)`; the exact seam values `L(2,2,2)=8/3`, `L(1,1,2)=4/3`, `L(2,1,1)=2` and the squared seam anomaly `(8/3)^2 > (4/3)^3`; the positive-polynomial identity `P(1+u)=9900+37980u+56439u²+42352u³+17094u⁴+3540u⁵+295u⁶` and the full inequality `R(t+1)^2 > 4R(t)^2` (`R(t+1)/R(t)>2`) for every `t≥1`; exact rank-4 independence of the four SU(2) seam pairing tensors `A,B,C,D` via a unimodular minor and uniqueness of the pairing coefficients `T=(1/3)A+(1/3)D-(1/6)B-(1/6)C`.
  2. **Independent exact-rational certificate (`PROVED`, finite/rational arithmetic; 55 PASS / 0 FAIL).** Pure-stdlib exact `Fraction` replay verifies all 256 entries of `T = P0⊗P0 + (1/3)P1⊗P1`, negative pairing mass `1/3`, Temperley-Lieb traces `tr(J^q)=2(-1)^(q/2)` (`tr(J^2)=-2`), the degree-3 closed form for `1≤a,b,c≤10` (1000 cases), the seam table and `L(2^4)=8`, `L(2^6)=4832/63`, the infinite-rank triangular minor for `R=1..8`, `R(t+1)^2>4R(t)^2` for `t=1..30`, the complete `F=18` one-doubled cap arithmetic (`4056` caps, aggregate `11491264/27`, anomalous `24` caps weight `3` vs normal `960` weight `260/27`), the `F=18` two-doubled sector (`540` pairs, `1,019,904` states, through-link sum `889904/9`), the 78-cube graph/`P_78`/Sturm root isolation/crossover obstruction (`P_78(-w_cube)<0`), and exact outward Bessel bounds for the fixed-coupling conditional certificate.
  3. **Fixed-coupling conditional row, with a non-breaking erratum (`PROVED-CONDITIONAL` arithmetic; `ERRATUM (non-breaking)`).** The complete row including `R_caps12+R_caps16+R_caps18` **and** `R_n11=4x^12·4800+4x^16·39,321,600` at `β_W=55615/100000`, `F_s=3/200`, `q_s=1001/1000` is `total=0.014998992241383 < 0.015`, exact margin **`1.007758617×10^-6 > 10^-6 > 0`** (`R_n11=7.281583584×10^-6`), with `T_0=11608` and gap lower bound `≥5.8356204651×10^-5`. The accepted headline `total=0.014998990690`, margin `1.00931×10^-6` omits `R_caps16+R_caps18=1.551396×10^-9`; the provisional `0.014991710657798652`, margin `8.289342×10^-6` omits `R_n11`. Both errors are non-breaking: the witness passes in every row, with the smallest margin still above `1.0×10^-6`.
  4. **Propagation erratum (`ERRATUM`, non-breaking).** The representation-classification note quotes the pre-`R_n11` row (`0.014991710657798652`, margin `8.289342×10^-6`) and never cites `R_n11`; its representation theorems are unaffected, but its certificate headline is superseded by the complete row above.
- **Scope:** fixed-coupling 4D SU(2) strong-coupling polymer/sheet combinatorics, seam-link matching algebra, finite cap census arithmetic, finite 78-cube hard-core polynomial/Sturm data, and Lean 4 formalization only. **No actual 4D SU(2) Wilson weak-coupling, crossover, mass-gap, continuum, or Clay theorem is claimed.** The positive weighted all-order seam/mixed-`k` multi-sheet tail, finite-shell completeness, crossover `2.2`, and actual-Wilson targets remain `OPEN`.
- **Constants:** `β_W=11123/20000`; `F_s=3/200`; `q_s=1001/1000`; `R_n11=7.281583584×10^-6`; pre-`R_n11` row `0.014991710657798652` / margin `8.289342×10^-6`; published row `0.014998990690` / margin `1.00931×10^-6` (omits `1.551396×10^-9`); complete row `0.014998992241383` / margin `1.007758617×10^-6`; `T_0=11608`; gap `≥5.8356204651×10^-5`; `R_caps18^two≤2.916580×10^-11` at `β=0.55615`; `L(2,2,2)=8/3`; `L(2^4)=8`; `L(2^6)=4832/63`; `P_78=1+78w+1941w²+19624w³+88479w⁴+183258w⁵+170107w⁶+62136w⁷+7332w⁸`; `r_min∈[0.02419025249351048,0.02419025249351137]`; `w_cube(2.2)≥0.040165819655`.
- **Files:** `CLAIM.md`, `REPORT.md`, `lean/C09CoreW51.lean`, `lean/compile.log`, `certify_w51.py`, `CERTIFICATE_W51.json`, `certify_w51.log`, `audit_w51.py`, `AUDIT_W51.json`, `audit_w51.log`, `STATUS.md`.
- **One-line public summary:** A no-sorry Lean 4 core and independent exact-rational certificate formalize the degree-2/degree-3 seam link-matching identities, the infinite flattening-rank minor, the unbounded normalized seam ratio, the rank-4 pairing-tensor obstruction, the 78-cube Sturm core and the corrected fixed-coupling certificate, while recording a small non-breaking omission of two cap shells in the accepted headline row.
- **Opening exploited:** prior-wave exact degree-2 matching/entropy core and 78-cube Sturm certificate; the exact degree-3 seam closed form, infinite-rank triangular minor, positive ratio polynomial and rank-4 pairing-tensor algebra of the representation classification; the corrected fixed-coupling `R_n11` certificate reconciliation.
- **Ledger item moved:** **C09-L6** (primary: machine-checked rational/finite/algebraic core for link/graph polynomial/Sturm/tail arithmetic and certified fixed-coupling row, with erratum), **C09-L3** (co-primary: degree-3 matching closed form and cap/two-doubled arithmetic formalized), **C09-L4** (co-primary: rank-4 pairing-tensor obstruction and infinite seam-flattening-rank minor proved), and **C09-L8** (consumer statement-fidelity corrections).

---

# Machine-checked rational core, exact certificate, and statement-fidelity audit for C09

## 1. Opening → result → ledger status change

| Opening exploited | Result delivered | Ledger status change |
|---|---|---|
| Prior degree-2 link-matching and unweighted entropy core; 78-cube polynomial/Sturm benchmark | Self-contained no-Mathlib Lean 4 file proves degree-2 and entropy theorems afresh and adds new theorems below; independent exact-rational certificate replays `P_78`/Sturm/crossover and cap census arithmetic | C09-L6 finite/algebraic core moves from prose/arithmetic scripts to a single machine-checked Lean artifact plus replayable certificate; full weighted tail remains `OPEN` |
| Exact degree-3 seam closed form `nadm(a,b,c)=a!b!c!/(x!y!z!)`; unbounded normalized ratio `R(t+1)/R(t)>2`; infinite-rank triangular minor `L(2r,j,j)` | Lean proves the general cross-multiplied closed form by strong induction, the diagonal family `nadm(2r,r,r)=(2r)!`, zero entries for `j<r`, the weight cross identity, the positive polynomial identity and `R(t+1)^2>4R(t)^2` for all `t≥1`; certificate checks closed form for 1..10 and triangular minor for `R=1..8` | C09-L3/C09-L1 obstruction core becomes machine-checked; no claim on positive weighted tail |
| Exact SU(2) seam tensor pairing-basis coefficients `(1/3,1/3,-1/6,-1/6)`, rank-4 basis and negative mass `1/3` | Lean proves Z-linear independence of `A,B,C,D` from an explicit unimodular 4-tuple minor and uniqueness of the scaled pairing coefficients `2A-B-C+2D`; certificate verifies `T=P0⊗P0+(1/3)P1⊗P1` on all 256 tuples, `tr(J^2)=-2`, negative mass `1/3` | C09-L4 obstruction core becomes machine-checked finite algebra; representation classification conclusion unchanged |
| Corrected fixed-coupling certificate rows (`R_n11`, cap shells `12/16/18`) | Independent Bessel/cap replay reproduces every published row and isolates a `1.551396×10^-9` omission of `R_caps16+R_caps18` from the accepted headline total; complete row is `0.014998992241383`, margin `1.007758617×10^-6 > 10^-6`, `T_0=11608`, gap unchanged | C09-L6/C09-L8 `ERRATUM (non-breaking)`: conclusion survives; exact headline total/margin corrected; representation-note pre-`R_n11` row flagged stale |

## 2. Lean 4 formalization

`lean/C09CoreW51.lean` imports only `Std`, uses no Mathlib, and compiles with Lean `4.37.0-rc2` with no errors and no `sorry`, `axiom`, `admit`, `native_decide`, or `ofReduceBool`. All 22 `#print axioms` entries list only `[propext]`, `[propext, Classical.choice, Quot.sound]`, or no axioms.

### 2.1 Definitions and proved theorems

- `fact`, `fact_pos`; `match2` with `match2_offdiag`, `match2_diag`, `degree2_link_weight_cross`.
- `N k = 12 (fact k)^12 (fact (k-1))^6` with `N_succ`, `entropy_factor_ge`, `N4_exact : N 4 = 20446719959719867318272`, and `entropy_lower : ∀ k ≥ 4, N k > 3·5^(6k-1)`.
- `match3 : Nat → Nat → Nat → Nat`: exact perfect-matchings count for three colours of labelled corners with no same-colour pair. It pairs a fixed corner of the first present colour with a corner of another colour (`match3 0 (b+1) (c+1) = (c+1)·match3 0 b c`; `match3 (a+1) b c = b·match3 a (b−1) c + c·match3 a b (c−1)`), with structural termination measure `a+c`.
- Zero-region lemmas: `match3_zero_left`, `match3_zero_mid`, `match3_zero_right` (if any colour exceeds the sum of the other two, the count is zero).
- **General degree-3 closed form (`match3_closed`):**
  `match3 (x+y) (x+z) (y+z) · x! · y! · z! = (x+y)! · (x+z)! · (y+z)!`
  for every `x,y,z : Nat`, proved by strong induction on `x+y` with the zero lemmas killing the boundary terms. This is the division-free form of `nadm(a,b,c)=a!b!c!/(x!y!z!)`, where `x=(a+b−c)/2`, `y=(a+c−b)/2`, `z=(b+c−a)/2`; it also covers all invalid parity/triangle cases because `match3` is zero off the triangle/parity region.
- Consequences: `match3_diag_2r_r_r : match3 (2r) r r = fact (2r)`; `match3_minor_zero : j<r → match3 (2r) j j = 0`; `degree3_diag_weight_cross : Lnum3 (2r) (2r) r r · (2r+1) = Lden3 (2r) · 2^(2r)`, i.e. `L(2r,r,r)=2^(2r)/(2r+1)`; `seam_112`, `seam_222`, `seam_1111`, `seam_222_weight_cross : L(2,2,2)=8/3`, and `seam_anomaly : 8²·27 > 4³·9` (no axioms).
- **Normalized seam-ratio theorem:** `R2num t = (fact(2t))^6·(2t+1)^3`, `R2den t = (fact t)^6·(fact(3t+1))^2` represent `R(t)^2`. `R2_step_identity` proves the exact cross-multiplied factorial identity reducing `R(t+1)^2/R(t)^2` to `64[(2t+1)(2t+3)]^3 / [(3t+2)(3t+3)(3t+4)]^2`. `Ppoly_identity` expands `P(1+u)` with the seven positive coefficients, `Ppoly_pos` proves `P(t)>0` for `t≥1`, and `R2_step_gt_four : 1≤t → 4·R2den(t+1)·R2num(t) < R2num(t+1)·R2den(t)`, i.e. `R(t+1)/R(t)>2` for every `t≥1`.
- **Seam pairing-tensor algebra:** `epsI`, `deI`, tensors `tA,tB,tC,tD` over `Int`. `pairing_tensors_independent` evaluates the four explicit 8-bit tuples `(0,0,0,0,0,0,0,0)`, `(0,0,0,1,0,0,0,1)`, `(0,0,1,0,0,0,1,0)`, `(0,0,1,1,0,0,1,1)` (the 4×4 minor has determinant `±1`) and proves that any integer linear combination vanishing on all 256 tuples has all coefficients zero (hence Q-independence after clearing denominators). `pairing_coeff_unique` proves that if an integer vector `(pA,pB,pC,pD)` satisfies `pA·A+pB·B+pC·C+pD·D = 2A−B−C+2D` on all tuples, then `(pA,pB,pC,pD)=(2,−1,−1,2)`, i.e. `T=(1/3)A+(1/3)D−(1/6)B−(1/6)C` has unique pairing-basis coefficients with negative mass `(1+1)/6=1/3`.

### 2.2 Axiom/sorry audit

`lean/compile.log` is the recorded compilation transcript of the final source: 22 axiom-report lines, zero `sorryAx`, zero errors. Allowed axiom sets only:

- `[propext]` or `[propext, Classical.choice, Quot.sound]` for theorems using induction/grind/omega;
- no axioms for `N4_exact`, `seam_anomaly`.

## 3. Independent exact-rational certificate (`certify_w51.py`)

Result: **`SUMMARY: PASS=55 FAIL=0`** (pure Python 3 stdlib, exact `int`/`Fraction`; floats display only). Sections:

- **A. Seam tensor (7 checks).** 256-tuple exact identity `T=P0⊗P0+(1/3)P1⊗P1` (0 mismatches); 4×4 minor determinant `±1`; unique pairing reconstruction; negative mass `1/3` and positive `2/3`; two negative channels; `tr(J^q)=2(−1)^(q/2)` (`q=2` gives `−2`); `−2κ<0` for positive κ.
- **B. Degree-3 seam link / flattening rank / ratio (26 checks).** Closed form matches the independent recurrence for all `1≤a,b,c≤10` (1000 cases); exact table `L(1,1)=1`, `L(2,2)=4/3`, `L(1,1,2)=4/3`, `L(2,1,1)=2`, `L(2,2,2)=8/3`, `L(1^4,2)=4`, `L(2^4)=8`, `L(1^6)=5`, `L(2^6)=4832/63`, `L(1,2,3)=2`, `L(1,1,4)=0`; seam anomaly squared; triangular minor `M_R[r,j]=L(2r,j,j)` for `R=1..8` (zeros for `j<r`, diagonal `2^(2r)/(2r+1)`, nonzero determinant); `R(1)^2=3` and `R(t+1)^2>4R(t)^2` exact for `t=1..30`; positive polynomial identity/coefficients; degree-4/6 ratios at `k=2` are `9/2` and `453/14`.
- **C. Cap shells (5 checks).** Six `caps18` subgroups: `4056` caps, `k0`-sum `31632`, aggregate `11491264/27`; normal embedded `960` at `260/27` vs anomalous `24` at `3`; `R_caps18` coefficients `670784/9`, `8467712/27`, `1011200/27`; two-doubled sector `540` pairs, `1,019,904` states, through-link `889904/9`, coefficients `7362320/81`, `646816/81`.
- **D. Fixed-coupling certificate (9 checks).** Exact outward Bessel intervals reproduce: legacy `0.014991719078` / `8.280922×10^-6`; pre-`R_n11` corrected row `0.014991710657798652` / `8.289342×10^-6`; `R_n11=7.281583584×10^-6`; complete row `0.014998992241383` / margin `1.007758617×10^-6 > 10^-6`; reconstruction of the published `0.014998990690` by subtracting `R_caps16+R_caps18=1.551396×10^-9`; exact `T_0=11608` wrapping test (passes at 11608, fails at 11607); exact logarithm series lower bound `gap≥5.8356204651×10^-5`; two-doubled shell bound `R_caps18^two≤2.916580×10^-11` at `β=0.55615`.
- **E. 78-cube graph/Sturm (9 checks).** 78 vertices; root-link neighbourhood `{1:60,4:18}`; 1062 edges; degree histogram `{22:12,24:48,34:6,42:12}`; exact independence polynomial `P_78` and `532,956` independent sets; squarefree Sturm chain with 8 simple positive roots; root isolation `r_min∈[lo,hi]`; at `β=2.2` certified lower bound `w_cube≥0.040165819655 > hi`; exact `P_78(-w_lo)=−0.061320745<0`.

## 4. Statement fidelity, errata, and scope audit

`audit_w51.py` ends `SUMMARY: AUDIT PASS (61 checks)`: certificate integrity, Lean source hygiene/axiom transcript, line-locked seed constants, `caps18` source data, and errata provenance.

### 4.1 Erratum 1 (non-breaking): accepted complete-row total/margin omits `R_caps16+R_caps18`

- Accepted headline (`strong-coupling verdict` and reconciliation note): complete row with `R_n11` is `total=0.014998990690`, margin `1.00931×10^-6`.
- Prior consumer row including all three cap shells but omitting `R_n11`: `total=0.014991710657798652`, margin `8.289342×10^-6`; add `R_n11=7.281583584×10^-6` gives complete `total=0.014998992241383`, exact margin `1.007758617×10^-6`.
- The discrepancy is `1.551396×10^-9 = R_caps16 + R_caps18`: the reconciliation profile kept only the `R_caps12` term while quoting the counts/caps row as if all cap shells were included.
- **Impact:** non-breaking. Complete total `<0.015`; complete margin `1.007758617×10^-6 >10^-6>0`; `T_0=11608` and gap `≥5.8356204651×10^-5` unchanged. After the two-doubled shell bound `≤2.916580×10^-11`, margin is still `≥1.00773×10^-6>0`. The exact complete-row total/margin should replace the published values; the qualitative `>10^-6` margin claim survives.

### 4.2 Erratum 2 (propagation, non-breaking): representation note uses pre-`R_n11` row

The representation-classification note reports `0.014991710657798652`, margin `8.289342×10^-6` and never mentions `R_n11` or the `0.014998990690` row. Its seam-tensor, infinite-rank and 78-cube representation theorems are unaffected; its conditional-certificate headline is superseded by the complete row above.

### 4.3 Line-locked fidelity (no overclaim)

- Line-locked and reproduced: `L(2,2,2)=8/3`, `L(2^4)=8`, `L(2^6)=4832/63`, `R_n11` formula and `7.28158×10^-6`, corrected `N_p(12,16)=(80,2728)`, cap aggregates `5200/3`, `538720/9`, `11491264/27`, `R_caps18^two` through-link `889904/9`, `T_0=11608`, gap `5.8356204651×10^-5`, `P_78`, `r_min` brackets, `w_cube(2.2)`, pairing coefficients and negative mass `1/3`, infinite-rank triangular minor and `L(2r,r,r)=2^(2r)/(2r+1)`.
- Not claimed: positive all-order weighted seam/mixed-`k` tail, finite-shell completeness, crossover `2.2`, actual 4D SU(2) Wilson `E`, mass gap, continuum existence, or Clay. The Lean and certificate results are fixed-coupling finite/rational algebra only.

## 5. Reproduction

All computations are pure Python 3 standard library plus Lean 4 core; no network, no third-party imports, no Mathlib.

```sh
python3 certify_w51.py    # writes CERTIFICATE_W51.json, certify_w51.log; expects PASS=55 FAIL=0
python3 audit_w51.py      # writes AUDIT_W51.json, audit_w51.log; expects AUDIT PASS (61 checks)
# Lean compile with toolchain leanprover/lean4:v4.37.0-rc2 (no Mathlib):
lean lean/C09CoreW51.lean  # transcript: lean/compile.log; 22 standard-axiom lines, no sorryAx/errors
```

## 6. Files

`CLAIM.md` (claim first), `REPORT.md`, `STATUS.md`, `lean/C09CoreW51.lean`, `lean/compile.log`, `certify_w51.py`, `CERTIFICATE_W51.json`, `certify_w51.log`, `certify_w51_stdout.log`, `audit_w51.py`, `AUDIT_W51.json`, `audit_w51.log`.

**Final labels:** `PROVED` - machine-checked Lean theorems (degree-2 and degree-3 matching closed form, diagonal/minor entries, weight cross identities, entropy lower bound, `P(1+u)` positive polynomial and `R(t+1)^2>4R(t)^2`, seam tensor rank-4/uniqueness) and exact-rational certificate (55/55 checks); `PROVED-CONDITIONAL` arithmetic - fixed-coupling complete row with margin `1.007758617×10^-6 > 10^-6` on named hypotheses; `ERRATUM (non-breaking)` - omitted `R_caps16+R_caps18` in the accepted complete-row total/margin and pre-`R_n11` representation-note row; `OPEN` - positive weighted all-order seam/mixed-`k` tail, finite-shell completeness, crossover `2.2`, actual 4D SU(2) Wilson weak-coupling/existence/mass gap/Clay.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
