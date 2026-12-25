# earlier report - Exact nonabelian S3 gauge-invariant testbed for bounded-density resampling-Poincaré barriers, exact gauge-sector constants, and bounded-witness repair of the smooth non-Gaussian counterexample

**Slot:** earlier report (Computation/Certification 3, E3) · **Campaign:** C16 UV-wing `(GC*)/(CD-poly-W)` · **Wave:** report · **Date:** 2026-12-24
**Reproducibility:** `checks.py` → `checks.log` (pure Python 3 stdlib, exact integer/Fraction arithmetic, deterministic; **71 PASS / 0 FAIL**, exit 0; run ~1 s CPU).
**Labels:** `PROVED` (complete finite algebra/certificates and exact rational bounds), `NUMERICAL` (float generalized-eigenvalue cross-check only), `COUNTEREXAMPLE` (abstract smooth probability family only), `OPEN` (actual 4D SU(2) Wilson).

## Integrator card

- **Exact claims/labels.**
  1. **`PROVED` (exact finite nonabelian gauge computation, §1-§3).** Take the 3-edge single-loop lattice-gauge model on group `S3` (order 6): edge configurations `(g1,g2,g3) ∈ S3^3` (216 states), holonomy `h=g1g2g3`, gauge group acting by simultaneous conjugation of all three edges, and gauge-invariant density `ρ(g)=1+t χ2(h)` where `χ2` is the standard 2-dimensional `S3` character (`χ2=2,0,−1` on classes `id, transposition, 3-cycle`). For `t=1/4,1/2,3/4`:
     - exact `S3` simultaneous-conjugation orbit count is **49** (Burnside `(6^3+3·2^3+2·3^3)/6=49`; verified by enumeration); the gauge-invariant nonconstant sector has dimension **48**.
     - exact density bounds `a/b=(q−p)/(q+2p)` for `t=p/q`: `1/2` (`t=1/4`), `1/4` (`t=1/2`), `1/10` (`t=3/4`); exact weight sums `Z=216q`.
     - exact integer-scaled matrices `Q` (resampling form for singleton blocks, each site in `m=1` block) and `C` (μ-covariance) are certified on the 48-dimensional gauge-invariant sector: **`Q−(a/b)C` is positive definite** (48 positive exact Bareiss pivots) and `C` is positive definite for all three `t`, both for singleton blocks and for pair blocks (3 pairs, `m=2`).
     - exact rational brackets for the gauge-invariant resampling-Poincaré constant `λ1^gi(t)` (exact PSD lower bound + explicit integer witness upper bound):
       `t=1/4`: `969/1000 ≤ λ1^gi ≤ 15050615529/15521378680 ≈0.96967002` (float `0.969669914110`);
       `t=1/2`: `887/1000 ≤ λ1^gi ≤ 64187405388/72313433831 ≈0.88762768` (float `0.887627564304`);
       `t=3/4`: `771/1000 ≤ λ1^gi ≤ 26373550198/34201122423 ≈0.77113113` (float `0.771131013144`).
       Since each lower bound exceeds `a/b` (`0.969>0.5`, `0.887>0.25`, `0.771>0.1`), the bounded-density constant `a/b` is **not sharp already in a nonabelian finite-group gauge-invariant sector**; this extends the abelian 2-bit non-sharpness of earlier report to a nonabelian gauge model.
     - pair-block (`m=2`) gauge-sector generalized-eigenvalue cross-check: float `λ≈1.000000000000` at all three `t` (`NUMERICAL` observation; exact `Q−(a/b)C ≻ 0` is certified, not `λ=1`).
  2. **`PROVED` (exact algebra + elementary smooth counterexample repair, §4).** For the earlier report family `X=Y+Z`, `Y` uniform on even-parity `E3={±1}^3` (`Y1=Y2Y3`), `Z~N(0,ε²I3)`, exact moment identity `E[(X1−X2X3)^2]=3ε²+ε⁴` and `Var(X1)=1+ε²` are reproduced with exact rational values `13/20`, `301/10100`, `30001/100010000`. For the bounded 1-Lipschitz witness `f2(x)=clip(x1,−2,2)`, a two-point variance identity gives `Var(f2(X1)) ≥ 4 p+ p− ≥ 1/4` for every `ε>0` (since `P(X1≥1)≥1/4` and `P(X1≤−1)≥1/4`), while 1-Lipschitz contraction against the conditioning variable `X2X3` gives `E1(f2) ≤ E[(X1−X2X3)^2]=3ε²+ε⁴`. Hence **`λ1^bounded ≤ 4(3ε²+ε⁴) → 0`** with explicit values `301/2500` at `ε=1/10` and `30001/25000000` at `ε=1/100`. This is a simpler, uniform-in-`ε` rigorous bounded-witness repair complementary to earlier report.
  3. **`PROVED` exact finite-volume decay + toy-to-Wilson flag (§5).** For `P` independent plaquettes of the S3 model the density ratio is exactly `((1−t)/(1+2t))^P`, giving `(1/2)^P`, `(1/4)^P`, `(1/10)^P` at `t=1/4,1/2,3/4`; it decays exponentially in `P`. **No volume-uniform `a/b` exists**; the S3 model is a finite toy, not 4D SU(2) Wilson. Actual 4D SU(2) Wilson `(GC*1)`, `(CD-poly-W)`, `(CD-subexp-subseq-W)`, `(SVG-W)` remain `OPEN`.
- **Scope:** finite nonabelian `S3` 3-edge gauge model (216 configurations) and abstract smooth `R^3` parity-plus-Gaussian family. No claim about 4D SU(2) lattice gauge measure or Clay problem.
- **Constants:** S3 orbits `49`, gauge-invariant sector `48`; `a/b=1/2,1/4,1/10`; exact `λ1^gi` brackets above; pair-block float `λ≈1`; bounded-witness constants `Var(f2)≥1/4`, `E1(f2)≤3ε²+ε⁴`, `λ1^bounded≤4(3ε²+ε⁴)`, values `301/2500`, `30001/25000000`.
- **Files:** `the working archive report/CLAIM.md`, `the working archive report/checks.py`, `the working archive report/checks.log`, `the working archive report/REPORT.md` (scratch: `the working archive report/explore.py`, not part of the certificate).
- **One-line public summary:** An exact nonabelian S3 gauge-invariant computation certifies the bounded-density all-chaos resampling-Poincaré barrier, computes tight rational brackets for its gauge-sector constant (showing `a/b` is not sharp), and gives a uniform bounded-test repair of the smooth non-Gaussian counterexample; actual Wilson remains open.
- **Opening exploited:** earlier report bounded-density product barrier; earlier report exact finite Z2 `2×2` gauge-invariant PSD check and 2-bit non-sharpness; earlier report/earlier report smooth non-Gaussian covariance counterexamples; earlier report bounded-witness repair. Delta vs earlier report: abelian `Z2` lower-bound check → nonabelian `S3` orbit algebra with exact `λ1^gi(t)` brackets, pair-block certificates and exact volume-decay audit.
- **Ledger item moved:** **C16-L3** (bounded-density/resampling-Poincaré barriers all chaos; smooth non-Gaussian/covariance counterexamples): finite nonabelian gauge-invariant testbed certified (`PROVED` exact finite algebra), exact gauge-sector non-sharpness brackets, and bounded-witness repair (`PROVED`/`COUNTEREXAMPLE` abstract). Actual-Wilson component unchanged `OPEN`. **Board note:** `campaigns/report/C16/LEDGER.md` row C16-L7 lists "lane earlier report" while `LANES.md` and `report/earlier report.md` assign earlier report to C16-L3; this report follows LANES/mission and flags the ledger typo for the Chief/Deputy (same class of board defect as earlier report/earlier report).

## 1. Exact nonabelian S3 three-edge gauge model

Let `G=S3` (all 6 permutations of `(0,1,2)`, multiplication `(ab)(i)=a(b(i))`). On a 3-edge loop (equivalently one vertex and three loop edges carrying a single triangle plaquette), configurations are `g=(g1,g2,g3)∈G^3` (`6^3=216` states). The holonomy is `h=g1g2g3`. The standard 2-dimensional irreducible character is
`χ2(id)=2`, `χ2(transposition)=0`, `χ2(3-cycle)=−1`,
with `Σ_g χ2(g)^2=6=|G|` and `Σ_g χ2(g)=0`. Gauge transformations at the vertex act by simultaneous conjugation `g_i ↦ k g_i k^{-1}`; `χ2` is a class function, so `h↦khk^{-1}` leaves `ρ(h)=1+tχ2(h)` invariant. For rational `t=p/q` (`0<p<q`), integer weights are `w(g)=q+pχ2(g)` with values `q+2p` (identity), `q` (transpositions), `q−p` (3-cycles). Hence
`a=min w=q−p`, `b=max w=q+2p`, `a/b=(q−p)/(q+2p)`.
For `t=1/4` `(p,q)=(1,4)`: weights `6,4,3`, `a/b=3/6=1/2`, `Z=Σ_{g∈G^3}w=36·Σ_{g∈G}w(g)=36·24=864=216q`.
For `t=1/2` `(1,2)`: weights `4,2,1`, `a/b=1/4`, `Z=432`.
For `t=3/4` `(3,4)`: weights `10,4,1`, `a/b=1/10`, `Z=864`.
The character sum vanishes, so `Z=216q` in all cases (checked exactly).

**Gauge orbits and invariant sector.** Enumerating simultaneous conjugation on the 216 states gives exactly 49 orbits with sizes summing to 216; Burnside's count `(6^3 + 3·2^3 + 2·3^3)/6=(216+24+54)/6=49` matches (transpositions have centralizer size 2, 3-cycles size 3). Orbit-indicator functions span the gauge-invariant algebra dimension 49 (including constants), so the nonconstant gauge-invariant sector has dimension 48. A basis modulo constants is `φ_a = 1_{O_a} − 1_{O_48}` (`a=0,…,47`), where `O_48` is the last orbit; these 48 functions are linearly independent modulo constants (if `Σ c_a φ_a` were constant then evaluating on `O_b` and `O_48` forces all `c_a=0`). Gauge invariance of all weights and orbit assignments is checked over all `216·6=1296` state-conjugation pairs.

## 2. Exact matrices, barrier and bracket method

Let `w_j` be integer weights, `Z=Σ_j w_j`, `μ(j)=w_j/Z`. For basis functions `φ_a`:
`G_int[a,b]=Σ_j w_j φ_a(j)φ_b(j)=Z·E_μ[φ_aφ_b]`, `m_int[a]=Σ_j w_j φ_a(j)=Z·E_μ φ_a`.
The covariance matrix is `C = Ctilde/Z^2` with `Ctilde[a,b]=Z·G_int[a,b]−m_int[a]m_int[b]` (integer matrix). For a block family `{V_x}` with every site in `m` anchors, `E_n(f)=m^{-1}Σ_x E_μ Var_μ(f|F_{V_x^c})`. Grouping states by the complement `V_x^c`, let `R_g=Σ_{j∈g}w_j`, `T_a(g)=Σ_{j∈g}w_jφ_a(j)`; then
`E_n(φ_a,φ_b)=Σ_blocks (1/m_B)[G_int[a,b]/Z − Σ_g T_a(g)T_b(g)/(Z R_g)]`.
Multiplying by a common integer `L` cleans all denominators: `Q = Qtilde/(Z L)` with integer `Qtilde`. Then for `c=p/q`, `Q−cC` has the sign of the integer matrix `M(p,q)=q Z Qtilde − p L Ctilde`. Exact positive definiteness is decided by fraction-free Bareiss symmetric elimination (integer pivots checked exactly; no floating point in the certificates). For a nonconstant integer vector `x`, the exact Rayleigh quotient is
`R(x)= Z·(x^T Qtilde x) / (L·x^T Ctilde x)`.
An exact PSD check at `c_lo` proves `λ1^gi ≥ c_lo`; evaluating `R(x)` for a rounded float eigenvector proves `λ1^gi ≤ R(x)`. Both sides are exact rationals and the witness satisfies `x^T Ctilde x>0`.

**Singleton blocks** (`V_x={site x}`, complement = other two edges, `m=1`): for a fixed complement pair, varying the remaining edge over `G` makes `h` run over all `G` bijectively, so every group has `R_g=Σ_{g∈G}w(g)=Z/36`; `L` is `Z/36` (singleton) or `2·6·(Z/36)=Z/3` (pair blocks), so all integer matrices are small.

**Pair blocks** (`V_x`=each of the three 2-site pairs, complement = remaining single edge, `m=2`): exact `Q−(a/b)C ≻ 0` is certified on the 48-dim gauge sector for all three `t`; the float generalized eigenvalue is `1.000000000000` (observed, `NUMERICAL`; no exact `λ=1` claim). Note `E_n≤Var` for pair blocks would give `λ≤1`; the observed value is consistent with equality.

## 3. Certified table (exact rationals from `checks.log`)

| `t` | `a/b` | exact `λ1^gi` bracket (singleton) | float `λ1^gi` | gap over `a/b` | pair-block exact barrier | pair float |
|---:|---:|---|---:|---:|---|---:|
| `1/4` | `1/2` | `969/1000 ≤ λ ≤ 15050615529/15521378680` | `0.969669914110` | `≥0.469` | `Q−(1/2)C ≻ 0` | `1.000000000000` |
| `1/2` | `1/4` | `887/1000 ≤ λ ≤ 64187405388/72313433831` | `0.887627564304` | `≥0.637` | `Q−(1/4)C ≻ 0` | `1.000000000000` |
| `3/4` | `1/10` | `771/1000 ≤ λ ≤ 26373550198/34201122423` | `0.771131013144` | `≥0.671` | `Q−(1/10)C ≻ 0` | `1.000000000000` |

- **Exact PSD certificates:** `Q−(a/b)C` has 48 positive Bareiss pivots for all three `t`, both singleton and pair blocks; `C` has 48 positive pivots (positive definite).
- **Non-sharpness:** `λ1^gi(t) ≥ 969/1000 > 1/2`, `≥887/1000 > 1/4`, `≥771/1000 > 1/10`. Thus the earlier report universal bound `λ_n ≥ a/b` holds but is far from sharp on this nonabelian gauge-invariant family; this is a finite-model constant statement only.
- **Labels:** exact orbit/dimension/PSD/bracket/witness computations `PROVED`; float `λ` values `NUMERICAL` cross-checks only.

## 4. Smooth non-Gaussian counterexample and bounded-witness repair (`PROVED`/`COUNTEREXAMPLE`)

Let `Y` be uniform on `E3={(1,1,1),(1,−1,−1),(−1,1,−1),(−1,−1,1)}`, `Z~N(0,ε²I3)` independent, `X=Y+Z`. Exact enumeration verifies `E Y_i=0`, `E Y_i²=1`, `E Y_iY_j=0` (`i≠j`), `Y1=Y2Y3`; hence `Cov(X)=(1+ε²)I3` (condition number 1) and the density is a strictly positive `C^∞` four-Gaussian mixture. Writing `X1−X2X3=Z1−Y2Z3−Y3Z2−Z2Z3`, all cross terms have zero Gaussian mean and
`E[(X1−X2X3)^2]=ε²+ε²+ε²+ε⁴=3ε²+ε⁴`.
Exact rational values of the unbounded ratio `(3ε²+ε⁴)/(1+ε²)` are `13/20` (`ε=1/2`), `301/10100` (`ε=1/10`), `30001/100010000` (`ε=1/100`).

**Bounded-witness repair.** The official `λ1` infimum is over bounded functions, so replace `x1` by `f2(x)=clip(x1,−2,2)`, which is bounded and 1-Lipschitz. Two facts:
1. **Variance lower bound:** By the two-point identity `Var(f)=½E[(f(X)−f(X'))²]` for an independent copy `X'`, and the event inequalities `P(X1≥1)≥¼`, `P(X1≤−1)≥¼` (on `Y1=+1`, `Z1≥0` gives `X1≥1` with probability `≥½·½=¼`; symmetrically for `−`), the events `{f2(X1)≥1}` and `{f2(X1)≤−1}` have probability at least `¼` each, so their cross contribution is at least `4·(¼)(¼)=¼`: `Var(f2(X1)) ≥ ¼` for every `ε>0`.
2. **Residual upper bound:** Since `f2` is 1-Lipschitz, `E1(f2)=E Var(f2(X1)|X2,X3) ≤ E[(f2(X1)−f2(X2X3))²] ≤ E[(X1−X2X3)²]=3ε²+ε⁴` (`f2(X2X3)` is a function of the conditioning variables).
Hence `λ1^bounded(μ_ε) ≤ (3ε²+ε⁴)/(¼)=4(3ε²+ε⁴)→0`, with exact upper bounds `301/2500=0.1204` at `ε=1/10` and `30001/25000000=0.00120004` at `ε=1/100`. This confirms the earlier report smooth family as a `COUNTEREXAMPLE` to covariance+smoothness-only barriers for bounded tests, and provides a simple uniform-in-`ε` repair complementary to earlier report (which proved `Var(f2)≥0.89` for `0<ε≤1/4`). It is an abstract probability model, not a gauge theory or Wilson measure; relative to the matching Gaussian its density ratio has `a=0`, so it does not contradict earlier report.

## 5. Finite-volume decay, toy-to-Wilson flags, and ledger change

For `P` independent triangle plaquettes (disjoint edges), the weight is a product of per-plaquette weights, so the exact density ratio is `((1−t)/(1+2t))^P`: at `t=1/4` `(1/2)^P`, at `t=1/2` `(1/4)^P`, at `t=3/4` `(1/10)^P`. At `P=8` these are `3.90625e−3`, `1.52588e−5`, `1e−8`; exponentially decaying in `P`. **Toy-to-Wilson overclaim flag:** (i) `a/b` is not volume-uniform, so the bounded-density barrier does not yield a uniform actual-Wilson `(CD-poly-W)`/`(SVG-W)` lower bound; (ii) the S3 3-edge model is a finite toy lattice gauge model, not 4D SU(2) Wilson; (iii) the smooth parity+Gaussian family is an abstract `R^3` probability model. Actual 4D SU(2) Wilson `(GC*1)/(CD-poly-W)/(CD-subexp-subseq-W)/(SVG-W)` stays `OPEN`.

**Ledger change.** C16-L3 moves from "bounded-density barrier `a/b` + abelian finite testbeds + smooth counterexample" to: nonabelian `S3` gauge-invariant sector exact dimension 48; exact PSD barrier `Q−(a/b)C ≻ 0` on singleton and pair blocks for `t=1/4,1/2,3/4`; exact rational brackets `λ1^gi` strictly above `a/b` (non-sharpness persists in nonabelian gauge sector); pair-block float `λ≈1`; exact bounded-witness repair `λ1^bounded≤4(3ε²+ε⁴)` for the smooth counterexample; exact volume-decay formula and explicit Wilson-scope flags.

## 6. Files and reproducibility

- `the working archive report/CLAIM.md` - claim, lane note, method, scope.
- `the working archive report/checks.py` - pure stdlib exact checks, sections S0-S5, **71 PASS / 0 FAIL**, exit 0.
- `the working archive report/checks.log` - captured output.
- `the working archive report/REPORT.md` - this report.
- `the working archive report/explore.py` - exploratory float script only; not part of the certificate and no claim relies on it.
Run: `cd the working archive report && python3 checks.py > checks.log 2>&1; echo $?` (expected `0`). Public submission via `the release process/submit_public.py --wave report --slot earlier report --title ... --summary ... --theme principal --src the working archive report/REPORT.md --dest research/...`; integrator owns review/commit/push.

**Exact labels.** S3 orbit count/dimension, exact integer matrices and Bareiss PSD certificates, exact rational brackets and witness quotients, exact moment identities, two-point lower bound, 1-Lipschitz upper bound and volume-decay formula: `PROVED`. Float generalized eigenvalues: `NUMERICAL` cross-checks only. Smooth parity+Gaussian family and parity boundary: `COUNTEREXAMPLE` (abstract models only, not Wilson). Actual 4D SU(2) Wilson `(GC*1)/(CD-poly-W)/(CD-subexp-subseq-W)/(SVG-W)`, mass gap, existence, Clay problem: `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
