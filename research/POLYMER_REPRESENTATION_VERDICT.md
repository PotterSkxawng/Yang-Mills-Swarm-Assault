# C09-L4 Representation Verdict: Signed Loop-Gas Obstruction, Local Criteria Ceiling, and the Vector-Valued Sheet-Polymer Requirement

## Integrator card

- **Exact claims / labels:**
  1. **Local criteria ladder and crossover ceiling - `PROVED` (finite exact graph/Sturm arithmetic), `CEILING` for local methods.** The 78-neighbour unit-cube compatibility graph has 1062 edges, 12 maximal link-cliques `K_11`, 356 maximal cliques, independence number 8, 532,956 independent sets, exact independence polynomial `P_78`, 8 simple negative roots, and nearest-root modulus `r_min ∈ [0.024190252493510478, 0.024190252493511366]`. Exact threshold brackets: `beta_KP ∈ [1.4025955,1.4025956]`, `beta_Shearer ∈ [1.4043481,1.4043482]`, `beta_FP ∈ [1.4540861,1.4540862]`, `beta_local_zero ∈ [1.9616204,1.9616205]`, `beta_tree ∈ [2.1449402,2.1449403]`; all are strictly below crossover `2.2`. At `beta=2.2`, `w_cube ∈ [0.040165819655,0.040165819655]` (lower/upper exact rationals around `0.040165819655`) exceeds `r_min` with certified lower ratio `>1.660413`, and `P_78(-w_cube)<0`.
  2. **Positive local loop-gas / FK random-cluster obstruction - `PROVED` (exact rational algebra, stated local class).** The exact 4-fundamental SU(2) seam link tensor is `T = P0⊗P0 + (1/3)P1⊗P1` in the spin-channel basis (256/256 entries checked) but has pairing-basis coefficients `(1/3, 1/3, -1/6, -1/6)`. Exact `6j = {1/2 1/2 1; 1/2 3/2 1} = -1/3` (square `1/9`); a twice-spin `1..4` scan has `180` negative among `363` nonzero symbols; the Temperley-Lieb fundamental loop weights are `tr(J^q)=2(-1)^{q/2}`, with `q=2` weight `-2`. Since `t_{1/2}(beta)=2I_2/I_1>0` for every `beta>0`, no positive local `delta`-pairing / standard-loop-gas / positive-fugacity FK random-cluster representation can equal the SU(2) Wilson seam tensor at any `beta>0`. Positive spin-channel weights `(1,1/3)` exist but do not constitute a positive loop/FK pairing gas.
  3. **Vector-valued seam link weights and profile-only counterexamples - `PROVED` (exact arithmetic) / `COUNTEREXAMPLE`.** For a link of degree `r` with incident sheet numbers `k=(k_1,...,k_r)`, `2m=sum k_i`, the exact matching weight is `L(k)=2^m/(m+1)! * nadm(k)`. For `k_i=2` all `i`, exact values are: `r=2: L=4/3`, `r=3: L=8/3`, `r=4: L=8`, `r=5: L=1088/45`, `r=6: L=4832/63`. At fixed degree 3 and fixed total `2m=6`, `L(2,2,2)=8/3`, `L(1,2,3)=2`, `L(1,1,4)=0`, so `L` is not a function of `(r,m)`. The exact `F=18` cap census has embedded groups with identical link-degree profile `((2,32),)` (base profile `((2,28),(3,4))`) but connected weights `260/27` (768+192 caps) and `3` (24 anomalous caps); aggregate connected coefficient `11491264/27` re-summed exactly. Hence profile-only and degree-2-factorized scalar activities are refuted.
  4. **C09-L4 representation classification - `PROVED` obstruction/classification; `PROVED-CONDITIONAL` surviving sheet-gas bridge; `OPEN` minimal missing lemma and actual Wilson.** Combining items 1-3 with the parity lemma and formal profile ceilings (`[0.55615,0.557]`, upper endpoints `0.5541/0.5568`, formal endpoint `0.600203`, all `< 2.2`): the positive local loop-gas/FK branch is killed; local cluster/KP/Shearer/clique/tree/independence-polynomial methods stop below crossover; profile-only reductions fail; the only surviving positive-term representation is the full vector-valued sheet/monodromy polymer gas. Its closure requires one minimal missing lemma: a degree-aware weighted all-order seam/mixed-`k` multi-sheet tail majorant plus finite-shell completeness (`(FC<=16)`/shells through 24, quoted embedded `N_p(18,20,22)`).
- **Scope:** Fixed-coupling 4D SU(2) strong-coupling polymer/sheet and local-link-tensor algebra only. No actual 4D SU(2) Wilson weak-coupling, mass-gap, continuum, or Clay theorem is claimed. All ceilings are method/representation ceilings, not no-gos for arbitrary nonlocal resummations or for Wilson at crossover.
- **Constants:** as itemized above; full machine-checked record in `checks_summary.json` and `checks.log`.
- **Files:** `REPORT.md`, `checks.py`, `checks.log`, `checks_summary.json` (pure Python 3 stdlib; 36 PASS / 0 FAIL in ~3 s).
- **One-line public summary:** Exact SU(2) seam-tensor signs kill positive local loop-gas/FK representations of Wilson, the exact 78-cube local criteria all stop below crossover `2.2`, and the surviving positive-term sheet-polymer representation needs vector-valued seam link weights and a degree-aware all-order multi-sheet tail.
- **Opening exploited:** Prior campaign C07 exact representation package - 78-cube compatibility graph/Sturm ladder, degree-2 link matching, parity lemma and profile ceilings, `F=18` anomalous cap census - combined with prior exact SU(2) seam-tensor/negative-`6j` loop-gas lemmas; all load-bearing constants independently re-certified here.
- **Ledger item moved:** **C09-L4** moved from `OPEN` to a classified verdict: positive local loop-gas/FK branch **obstructed (`PROVED`)**; local cluster/Shearer/clique/parity criteria **capped below crossover (`PROVED` finite/`CEILING`)**; profile-only/degree-2-factor reductions **refuted (`COUNTEREXAMPLE`)**; surviving vector-valued sheet gas reduced to the single named missing lemma **`OPEN`** (degree-aware weighted all-order seam/mixed-`k` tail + finite-shell completeness).

---

## 1. Setting and exact objects

Let `beta = beta_W` be the 4D SU(2) Wilson lattice coupling, `u=u(beta)=I_2(beta)/I_1(beta)`, and let a "cube polymer" be a unit 3-cube support through a fixed base cube, with single-sheet activity `w_cube = 4u^6`. The strong-coupling character expansion organizes connected closed sheet components into a polymer gas with support weights `w_0(K)` carrying sheet numbers `k_p`, monodromies, and link-matching factors `L(k_1,...,k_r)`. The prior C07 package supplies the exact local compatibility graph of the 78 neighbour cubes sharing at least one lattice link with a fixed cube, the parity lemma (`H_2(Z^4;Z_2)=0` forces even `F=sum_p k_p` for closed sheet cycles), and exact hybrid/profile ceilings. This report asks the C09-L4 representation question: which cluster / loop-gas / Shearer / clique / parity / non-KP descriptions can actually represent the SU(2) Wilson gas, and what is the precise obstruction or missing lemma?

All computations below were run independently from scratch in pure Python 3 standard library with exact `int`/`fractions.Fraction` decisions; floats appear only for display. `checks.py` records **36 PASS / 0 FAIL**; log in `checks.log`.

## 2. Local compatibility graph and exact local-method ceiling (Theorem 1)

**Theorem 1 (`PROVED` finite graph/Sturm; `CEILING` for local criteria).** Let `G_78` be the graph on the 78 unit cubes sharing a link with a fixed cube, adjacent when they share a lattice link.

1. `G_78` has `1062` edges, degree histogram `{22:12, 24:48, 34:6, 42:12}`, `12` link-cliques `K_11` (each maximal), `356` maximal cliques with maximum clique size `11`, independence number `alpha=8`, and `532,956` independent sets.
2. Its independence polynomial is exactly
   `P_78(w) = 1 + 78w + 1941w^2 + 19624w^3 + 88479w^4 + 183258w^5 + 170107w^6 + 62136w^7 + 7332w^8`.
3. `P_78(-x)` has exactly `8` simple positive roots; the nearest zero modulus is bracketed by `r_min ∈ [0.024190252493510478, 0.024190252493511366]`.
4. Exact rational Bessel enclosures and monotone `w_cube(beta)` bracketing give:
   - `beta_KP ∈ [1.4025955, 1.4025956]`,
   - `beta_Shearer ∈ [1.4043481, 1.4043482]`,
   - `beta_FP ∈ [1.4540861, 1.4540862]`,
   - `beta_local_zero ∈ [1.9616204, 1.9616205]`,
   - `beta_tree ∈ [2.1449402, 2.1449403]`.
   Every upper endpoint is strictly less than crossover `2.2`.
5. At `beta=2.2`, exact Bessel intervals give `w_cube ∈ [0.040165819655..., 0.040165819655...]`, strictly above `r_min` with certified ratio lower bound `>1.660413`; the exact alternating-polynomial lower bound satisfies `P_78(-w_cube(2.2)) < 0`.

**Proof / certification.** Direct Z^4 cube-link enumeration builds the 78 vertices and checks the edge/degree counts and the 12 maximal link `K_11`s. Bron-Kerbosch with pivoting enumerates all 356 maximal cliques; maximum size 11. Exact independence-polynomial recursion on bitmasks yields the coefficient tuple, sum `532956`, degree `8`. Square-free exact Sturm chains on `P_78(-x)` isolate all 8 positive roots with rational bisection. Rational Bessel series with outward geometric remainder bound `u`, hence `w_cube=4u^6`; bisection on a `10^{-7}` rational grid with outward `Fraction` checks certifies each listed bracket. See `checks.py` section A.

**Representation consequence.** Any local cluster/Kotecky-Preiss, Shearer, Fernández-Procacci, link-clique, exact local-zero (independence-polynomial zero-free disk), or regular-tree criterion acting on this 78-cube compatibility graph has certified threshold at most `2.1449403 < 2.2`. This is a sharp local-method ceiling, not a no-go for nonlocal overlap-aware resummations; in particular parity alone or exact finite-shell bookkeeping does not lift a local criterion to crossover (section 4).

## 3. Exact SU(2) seam tensor and the positive loop-gas obstruction (Theorem 2)

**Theorem 2 (`PROVED` exact algebra in the stated local class).** There is no positive local `delta`-pairing / standard Temperley-Lieb loop gas with positive loop fugacity (nor a standard positive-weight FK random-cluster pairing gas) representing the 4-fundamental SU(2) Wilson seam link tensor at any `beta>0`.

**Proof / certification.** Label the four fundamental link indices by `a,c` on one side and `e,g` on the other; each plaquette contributes an epsilon contraction. Define the exact seam tensor as the hadamard/epsilon combination
`T = (1/3) A + (1/3) D - (1/6) B - (1/6) C`,
where `A = delta_ae delta_cg delta_bf delta_dh`, `D = eps_ac eps_eg eps_bd eps_fh`, `B = eps_ac eps_eg delta_bf delta_dh`, `C = delta_ae delta_cg eps_bd eps_fh`. Checking all `2^8=256` index tuples verifies
`T = P0⊗P0 + (1/3) P1⊗P1`,
with `P0` the antisymmetric singlet projector and `P1` its complement. Thus `T` has positive spin-channel coefficients `(1,1/3)` but pairing-basis coefficients `(1/3,1/3,-1/6,-1/6)` with two strictly negative entries. The Racah formula gives `{1/2 1/2 1; 1/2 3/2 1}=-1/3` exactly (square `1/9`); scanning all admissible twice-spin labels in `{1,2,3,4}^6` gives `363` nonzero `6j` symbols, `180` of them negative. For `J=[[0,1],[-1,0]]`, exact `2x2` matrix powers give `tr(J^q)=2(-1)^{q/2}`, so a closed 2-strand fundamental loop has weight `-2` (`q=2`). Since the Wilson character coefficient `t_{1/2}(beta)=2I_2(beta)/I_1(beta)` is strictly positive for every `beta>0` (all Bessel series terms positive), the exact seam tensor at any positive coupling is a positive scalar multiple of `T` and inherits both the negative pairing coefficients and the negative loop weight. A loop/FK gas with nonnegative local pairing weights and positive fugacity has nonnegative coefficients in the pairing basis and nonnegative loop weights; it therefore cannot equal the SU(2) seam tensor at any `beta>0`. See `checks.py` section B.

**Scope.** The obstruction is to the natural local positive pairing/fugacity loop-gas and FK random-cluster class at the local link tensor. It does **not** rule out signed loop gases, nonlocal positive representations, or spin-channel basis positivity; the spin-channel decomposition `(1,1/3)` is positive but is a recoupling/spin-network representation, not a positive pairing loop gas. This kills the loop-gas/FK positivity branch of C09-L4 and explains why any surviving positive-term representation must be the surface/sheet polymer gas rather than a positive FK loop soup.

## 4. Vector-valued seam link weights and counterexamples (Theorem 3)

**Theorem 3 (`PROVED` exact arithmetic; `COUNTEREXAMPLE` to profile-only/degree-2-factor weights).** At a lattice link of degree `r` with incident sheet numbers `k=(k_1,...,k_r)`, total `2m=sum_i k_i`, the exact link-matching weight is
`L(k) = 2^m/(m+1)! * nadm(k)`,
where `nadm(k)` is the number of perfect matchings of `2m` coloured corners with no equal-colour pair.

1. For degree 2, `L(k,k)=2^k/(k+1)` (`k=1..10` re-checked exactly).
2. For all-twos `k_i=2`, exact recursion and inclusion-exclusion agree:
   - `r=2`: `nadm=2`, `L=4/3`;
   - `r=3`: `nadm=8`, `L=8/3`;
   - `r=4`: `nadm=60`, `L=8`;
   - `r=5`: `nadm=544`, `L=1088/45`;
   - `r=6`: `nadm=6040`, `L=4832/63`.
3. `L` is vector-valued, not a function of `(r, total m)`: at degree 3 and `2m=6`, `L(2,2,2)=8/3`, `L(1,2,3)=2`, `L(1,1,4)=0`.
4. The exact `F=18` cap census re-summed from the prior `caps18.json`: embedded groups with identical link-degree profile `((2,32),)` and base profile `((2,28),(3,4))` have connected weights `260/27` (768 cache + 192 completion caps) versus `3` (24 anomalous embedded caps; same 32 states). The aggregate connected coefficient is `11491264/27`. Thus no link-degree-profile-only or per-plaquette scalar activity can determine the actual seam/cap weight.

**Representation consequence.** Any cluster/loop-gas/Shearer/clique/parity representation of the multi-sheet strong-coupling gas that aggregates weights by support profile, link-degree profile, or a degree-2-normalized per-plaquette factor is refuted by exact finite arithmetic. A valid representation must keep the full vector `k` at every link (and, for caps, the actual four-link incidence topology, not just degrees). This is the exact arithmetic gap left open for the C09-L1 seam/mixed-`k` tail.

## 5. C09-L4 representation classification and minimal missing lemma (Theorem 4)

**Theorem 4 (`PROVED` representation classification; `PROVED-CONDITIONAL` surviving bridge; `OPEN` missing lemma/actual Wilson).**

1. **Killed branch:** positive local `delta`-pairing/loop-gas/FK random-cluster representations of actual SU(2) Wilson do not exist at any `beta>0` (Theorem 2).
2. **Capped branch:** local cluster/KP/Shearer/Fernández-Procacci/clique/local-zero/regular-tree criteria on the exact 78-cube graph stop at `beta <= 2.1449403 < 2.2` (Theorem 1). Parity (`F` even for closed sheet cycles) and exact finite-shell corrections give formal profile ceilings bracketed in `[0.55615,0.557]` (with earlier parity ceilings `[0.553,0.5541]`, `[0.556,0.5568]` and formal endpoint `0.600203`); all exact upper endpoints remain below `2.2` (ratios `2.2/0.557 = 3.9497...` and `2.2/0.55615 = 3.9558...`). The `beta=1.1` finite-low zero-tail infeasibility and tail-rate brackets `mu_crit^odd in (4.50,4.55)`, `mu_crit^even in (4.60,4.70)` inherited from the prior formal-profile analysis are consistent with this ceiling. These are method/formal-profile ceilings, not a no-go for arbitrary non-KP resummations or actual Wilson at crossover.
3. **Refuted reductions:** profile-only, link-degree-only, and degree-2-factorized scalar activities fail (Theorem 3); anomalous 24 `F=18` caps have the same link-degree profile as normal embedded caps but weight `3` rather than `260/27`.
4. **Surviving representation:** the full vector-valued **sheet/surface polymer gas** with monodromy-dependent weights `w_0(K)` and exact link-matching factors `L(k_1,...,k_r)` is positive-term in the strong-coupling expansion and remains the only viable positive-term representation for actual Wilson at fixed strong coupling. Its local compatibility graph is `G_78`; its parity constraint `F` even is exact; its finite low-weight census through one doubled plaquette at `F<=18` is exact.
5. **Minimal missing lemma (the only closure blocker at fixed strong coupling):** a **degree-aware weighted all-order seam/mixed-`k` multi-sheet tail majorant** for actual Wilson sheet components, together with completeness of finite supports (`(FC<=16)` beyond the repaired cap classes and shells through `F<=24`, or a proved support-growth bound) and the quoted embedded counts `N_p(18,20,22)=(23508,80480,551408)`. Conditional on this missing lemma, the existing fixed-coupling `(M°)` machinery yields `(M°)` for `T>=11608` and lattice gap at least `5.8356204651e-5` at `beta_W=55615/100000`; it does not reach crossover `2.2` (`2.2/0.55615=3.9558`, and the fixed-weak-coupling portal separation remains open). Actual 4D SU(2) Wilson weak-coupling mass gap / Clay remains `OPEN`.

**Why this is the precise C09-L4 change.** The ledger item asked for cluster/loop-gas/Shearer/clique/parity/non-KP representations for actual Wilson. The answer proved here is a dichotomy: the positive local loop-gas/FK branch is algebraically impossible; the local cluster/Shearer/clique/tree/parity branch is capped by exact finite graph/Sturm arithmetic strictly below crossover; profile-only reductions are refuted by exact seam-link/cap counterexamples; the surviving vector-valued sheet-polymer gas is reduced to one named missing lemma (degree-aware weighted seam/mixed-`k` all-order tail + finite-shell completeness). No actual-Wilson mass-gap or continuum claim is made.

## 6. Reproduction and file map

Run from this slot directory:
```
python3 checks.py
```
produces stdout and writes `checks.log` and `checks_summary.json`. Current result: **SUMMARY PASS=36 FAIL=0 time≈3.1 s**.

- `checks.py` - pure-stdlib exact checker: section A (graph/cliques/independence polynomial/Sturm/thresholds/crossover), section B (seam tensor, `6j` sign scan, Temperley-Lieb traces), section C (link-matching recursion/inclusion-exclusion, all-twos degree 2..6 table, vector-valued counterexamples, exact `F=18` cap arithmetic), section D (cross-thread parity/profile ceiling order checks).
- `checks.log` - full PASS/FAIL log.
- `checks_summary.json` - machine-readable exact constants.
- `REPORT.md` - this report.

**Final labels (stated once):** `PROVED` - exact 78-graph/clique/independence-polynomial/Sturm arithmetic, exact threshold brackets, exact SU(2) seam-tensor coefficients, exact `6j` sign scan and Temperley-Lieb loop traces, exact link-matching formula/table and vector-valued counterexamples, exact cap-arithmetic re-sum. `CEILING` - local cluster/KP/Shearer/Fernández-Procacci/clique/local-zero/tree criteria and formal parity-profile ceilings below crossover `2.2`. `PROVED-CONDITIONAL` - surviving sheet-polymer bridge conditional on the named degree-aware weighted seam/mixed-`k` all-order tail and finite-shell completeness. `COUNTEREXAMPLE` - positive local loop-gas/FK representation of the SU(2) seam tensor at any `beta>0`; profile-only/degree-2-factor weights. `OPEN` - minimal missing degree-aware weighted all-order seam/mixed-`k` multi-sheet tail, `(FC<=16)`/shells-through-24 completeness, crossover `2.2` for actual Wilson, and actual 4D SU(2) Wilson mass gap/Clay.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
