# Certifiably negative closed lattice spin-network support at area 32, and the orientable edge-manifold positivity theorem

## Integrator card

- **Exact claims and labels.**
  1. `COUNTEREXAMPLE` (certified finite lattice support; closed-support positivity refuted): there exist two distinct connected **closed** lattice-embeddable SU(2) spin-network supports in Z^4, each of area `F = 32` with `V = 32`, `E = 63`, Euler characteristic `chi = 1`, link-degree profile `{2: 62, 4: 1}` (one 4-valent link, all other links 2-valent), mod-2 boundary `0`, nonorientable and nonmanifold, whose exact all-fundamental amplitude is
     `Amp(1/2,...,1/2) = -1/2147483648 = -2^{-31} = -2^{V-E}`.
     Both values are independently recomputed by two exact evaluators (oriented-epsilon rollback DSU and exact Gram-projector/Weingarten contraction), agreeing with the stored census. Hence the closed-support positivity statement `I_S(beta) >= 0 for every connected lattice-embeddable closed support` is **false**: the leading activity term is `-2^{-31} rho_{1/2}(beta)^{32} < 0` for every `beta > 0`, the next spin assignment has cost at least `33`, and analyticity at `beta = 0` gives `I_S(beta) < 0` for all sufficiently small `beta > 0`. This closes the closed-support positivity leaf left `OPEN` by the prior seed, in the finite lattice-support class.
  2. `PROVED` (exact positive sign theorem for the complementary class): let `S` be any finite connected **orientable** closed 2-complex made of unit square plaquettes in Z^4 in which every link lies in exactly two face sides (link degree 2; "edge-manifold"). For each vertex `v` let `c_v` be the number of connected components of the vertex link at `v`. Then
     `Amp_S(1/2,...,1/2) = +2^{(sum_v c_v) - E} > 0`.
     In particular, every closed orientable **vertex-manifold** edge-manifold support (`c_v = 1` for all `v`) has `Amp_S = +2^{V-E} > 0`. Vertex-pinched orientable supports gain the expected factor `2^{c_v - 1}` at a pinched vertex (`c_v = 2` gives `2^{V-E+1}`). Finite checks: cube `2^{-4} = 1/16`; `2x2` plane plus boundary loop `2^{-3} = 1/8`; `2x2x2` block boundary `2^{-22} = 1/4194304`; two cubes touching at one vertex `2^{16-24} = 1/256`; and all 36 manifold supports in the 176-support closed pair-XOR census (all orientable) match `+2^{(sum c_v)-E}` exactly. The nonorientable sign can be negative: each of the four area-18 Mobius bands plus its boundary loop has `Amp = -2^{-18} = -1/262144`.
  3. `PROVED` (exact decomposition/mechanism of the negative supports): each negative closed support is the symmetric difference `S Delta T` of two area-18 negative Mobius-band supports with the same boundary `B0`, in a **unique** pair of the 128-band orbit, and the two bands overlap in exactly two faces (`40512162`, `42609320`). At the single 4-valent link (`(1,(1,0,0,0))`), the SU(2) 4-occurrence Haar integral has three Weingarten matchings with exact contributions `-1/3221225472`, `+1/6442450944`, `-1/3221225472`, summing to `-1/2147483648 = -2^{-31}`. Mixed-sign branching at the degree-4 link is the mechanism by which a nonmanifold closed support can be negative even though all 2-valent links are sign-controlled.
  4. `OPEN` (sharp frontier / minimal missing lemma): for closed **manifold** supports (edge-manifold, `c_v = 1`), positivity would follow if every such lattice-embeddable support in Z^4 were orientable; equivalently the minimal missing lemma is **existence of a closed nonorientable edge-manifold square-plaquette 2-cycle in Z^4**. None exists in the checked finite catalogs: the area<=18 seed scan has 4 nonorientable edge-manifold reps all with boundary `B0`; all 36 manifold supports in the 176-support pair-XOR census are orientable and positive; and no interior-disjoint pair exists among the 128 Mobius bands checked here (which would give a closed Klein-bottle pair-XOR). The minimal area of a closed negative support also remains `OPEN` (area 32 is certified; smaller non-pair-XOR closed supports were not exhaustively excluded).
  5. **Cross-thread synthesis for C10-L4.** Combining the seed Mobius negativity, the companion pair-XOR census, the orientable edge-manifold positivity theorem, and the independent verification here: global sign / closed-support positivity over connected lattice-embeddable supports is `COUNTEREXAMPLE`; boundary-`B0` positivity is `COUNTEREXAMPLE` (inherited, re-decomposed here); closed orientable edge-manifold positivity is `PROVED`; remaining closed manifold-class positivity reduces to the orientability lemma above. The companion C10-L1/L5 norm obstructions (weighted Plancherel contraction vs unweighted character-`l1` failure) are independent and unaffected: `(CF)_SN` uses absolute-value/weighted norms, so a negative closed support refutes unsigned positive-gas style arguments but does not by itself break weighted `(CF)_SN`; actual-Wilson `(CF)_SN`, `(UCA*)`, `(CB0)/(CB1)`, seed `E`, mass gap and Clay remain `OPEN`.
- **Scope:** finite lattice-embeddable square-plaquette supports in Z^4, exact fundamental SU(2) spin-network amplitudes, and the exact small-`beta` activity leading-term sign. No actual 4D SU(2) Wilson theorem, continuum limit, or mass-gap statement is claimed.
- **Constants:** `-2^{-31} = -1/2147483648` (negative closed amplitude), `-2^{-18} = -1/262144` (Mobius band with boundary loop), `-2^{-16} = -1/65536` (inherited cap), `V = 32`, `E = 63`, `F = 32`, `chi = 1`, link degrees `{2: 62, 4: 1}`, 176 canonical closed pair-XORs (`174` evaluated, `2` skipped, `2` negative, `172` positive with all `172` orientable_deg2 supports positive, `36` manifold all orientable/positive), `128 = 4 x 32` Mobius bands, overlap `2` faces, Weingarten branches `-2^{-30}/3 + 2^{-31}/3 - 2^{-30}/3`.
- **Files:** `CLAIM.md`, `REPORT.md`, `checks.py`, `checks.log` (`SUMMARY: PASS=55 FAIL=0`, exit 0, pure Python 3 stdlib, deterministic, read-only inputs); exploratory helpers `analyze_hit.py`, `decompose_hit.py`, `decompose_both.py`, `verify_two_negs.py`, `disjoint_mobius.py`, `test_formula.py`, `test_pinched.py`, `branch_decomp.py`.
- **One-line public summary:** A certified 32-plaquette closed lattice-embeddable spin-network support has exact fundamental amplitude `-2^{-31}`, refuting closed-support positivity, while every orientable closed edge-manifold support is proved to have positive amplitude `2^{(sum c_v)-E}`.
- **Opening exploited:** prior Mobius negative boundary-`B0` supports and closed-support-positive caps; the companion independent pair-XOR census of closed supports; companion norm/recoupling and Q8/SU(2) weighted-norm results. Credit: the discovery of the pair-XOR negative candidate and its census is from the companion computation thread (earlier report); the present thread independently recomputes both negative supports with two exact evaluators, decomposes them uniquely into seed Mobius bands, proves the orientable edge-manifold sign theorem, and synthesizes the C10-L4 verdict.
- **Ledger item moved:** C10-L4 (spin-network sign/global positivity; Mobius negative amplitudes and closed-support positivity) moves from `OPEN` closed-support positivity to `COUNTEREXAMPLE` (certified finite closed lattice support, area 32) plus `PROVED` positive class (closed orientable edge-manifold) and an explicit minimal missing lemma for the closed manifold restriction. Actual-Wilson scope unchanged (`OPEN`).

---

## 1. The certified negative closed supports

### 1.1 Census inputs and exact recomputation

The companion pair-XOR census (`closed_pair_amps.json`) has 176 canonical closed supports obtained as symmetric differences of pairs of the 128 area-18 negative Mobius bands (four cubic orbits of size 32). Of these, 174 are evaluated and 2 are complexity-skipped (`skipped_complexity_43046721`, `skipped_complexity_1594323`; both recorded `orientable_deg2 = True`; neither is used as a claim). The evaluated amplitude distribution contains exactly two negative entries, each `-1/2147483648`; all other 172 evaluated amplitudes are positive, and every one of the 172 supports with `orientable_deg2 = True` is positive.

For each of the two negative keys, `checks.py` decodes the unit plaquettes in Z^4 and recomputes:
- `fund_integral_dsu(loops) = -1/2147483648`;
- `fund_integral_gram(loops) = -1/2147483648`;
- stored JSON amplitude `-1/2147483648`;
- boundary edges `0`; face-adjacency components `1` (using all shared links); `V = 32`, `E = 63`, `F = 32`, `chi = 1`;
- link-degree histogram `{2: 62, 4: 1}`, unique 4-valent link `(1,(1,0,0,0))` (direction 1, tail `(1,0,0,0)`);
- orientability test on the 62 degree-2 links: inconsistent, so nonorientable; nonmanifold at the single 4-valent link;
- equality `-1/2147483648 = -2^{V-E}`.

Both negative supports are distinct and are not related by the 64-element cubic stabilizer of the boundary loop. One of them equals the logged `search_closed.log` hit; the other is the second canonical negative support.

### 1.2 Why this refutes closed-support positivity

For a connected support `S` with `F` faces, the activity in the character/spin-network expansion has leading term at all-fundamental labels `j_f = 1/2`:
`I_S(beta) = Amp_S(1/2,...,1/2) rho_{1/2}(beta)^F + (terms of strictly higher cost)`.
Here `F = 32`, the leading coefficient is `-2^{-31} < 0`, `rho_{1/2}(beta) > 0` for `beta > 0`, and the next spin assignment has cost at least `F + 1 = 33` (the seed convention assigns cost `2j` per face, so all-fundamental cost is `32` and one spin-1 face has cost `33`). Analyticity at `beta = 0` (finite support, finite spin sums at each cost) therefore gives `I_S(beta) < 0` for all sufficiently small `beta > 0`; the leading monomial `-2^{-31} rho_{1/2}(beta)^{32}` is already strictly negative for every `beta > 0`. Thus closed-support positivity fails for a connected lattice-embeddable closed support, not merely for boundary-`B0` supports. This is a finite-support counterexample in Z^4; it is not an actual 4D Wilson theorem.

---

## 2. Decomposition into two negative Mobius bands

Reconstructing the four area-18 negative orbit reps from the seed orbit table and closing under the 64-element cubic stabilizer gives 128 distinct area-18 supports. For each of the two negative area-32 supports, exhaustive search over ordered pairs shows a **unique** unordered decomposition `target = S Delta T` with `S,T` in the 128-band set:
- `S` is in orbit `1853` (group element 59) and `T` is in orbit `2102` (element 57) for one negative support, or orbit `2103` (element 57) for the other;
- `|S| = |T| = 18`, `|S intersect T| = 2`, shared faces `40512162` (plane `(0,3)`) and `42609320` (plane `(0,1)`), hence `|S Delta T| = 18 + 18 - 2*2 = 32`;
- both `S` and `T` satisfy: boundary mod 2 equals the straight `B0` loop (8 edges); with `B0` added, all 40 links have degree 2, `V = 22`, `E = 40`, `chi = 0`, face adjacency one component, orientable test false, and exact amplitude `-1/262144 = -2^{-18}`.

Thus each negative closed support is a gluing of two seed negative Mobius bands along their shared `B0` boundary after cancelling two overlapping faces; the cancellation leaves one 4-valent link at which the sign is decided.

---

## 3. Orientable edge-manifold positivity theorem

### 3.1 Statement and proof

**Theorem.** Let `S` be a finite connected closed 2-complex of unit square plaquettes in Z^4 such that every link belongs to exactly two face sides (link degree 2). For a vertex `v`, let `c_v` be the number of connected components of the vertex link graph (vertices: lattice links incident to `v`; edges: face corners at `v`). If `S` is orientable, then
`Amp_S(1/2,...,1/2) = +2^{(sum_v c_v) - E} > 0`.

**Proof.** Expand each face as the trace of the product of the four fundamental link matrices along its boundary (inverse for a negatively traversed side). Integrate over each link `U in SU(2)`. Since each link occurs exactly twice, one uses either
`int U_{ab} (U^{-1})_{cd} dU = (1/2) delta_{ad} delta_{bc}` (oppositely oriented occurrences), or
`int U_{ab} U_{cd} dU = (1/2) eps_{ac} eps_{bd}` (equally oriented occurrences, using pseudoreality of the fundamental representation).
Each link integral contributes a factor `1/2` and pairs the four half-edge indices. After all `E` links are integrated, the face-side contractions produce a 2-regular graph on the face corners; traversing it gives closed index loops in bijection with the cycles of the vertex links. Each connected component of a vertex link contributes one independent index loop, and each loop summed over its fundamental SU(2) index gives `dim(1/2) = 2`; there are `sum_v c_v` loops. The sign is the product of the `eps` tensors from equally oriented links. If `S` is orientable, choose a face orientation assignment in which every shared link is traversed in opposite directions by its two incident faces; then every link integral is of the delta type with no `eps` factor, every loop contributes `+2`, and the amplitude is `2^{sum_v c_v} (1/2)^E > 0`. QED.

### 3.2 Finite checks and nonorientable witnesses

`checks.py` verifies the formula exactly on:
- unit cube boundary: `V=8,E=12,F=6,sum_c=8`, `Amp=1/16=2^{-4}`;
- `2x2` flat square plus its `2x2` boundary loop (a sphere): `V=9,E=12,F=5,sum_c=9`, `Amp=1/8=2^{-3}`;
- `2x2x2` block boundary: `V=26,E=48,F=24,sum_c=26`, `Amp=1/4194304=2^{-22}`;
- two unit cubes touching at exactly one vertex: `V=15,E=24,F=12,sum_c=16` (the shared vertex link has 2 components), `Amp=1/256=2^{16-24}`;
- all 36 manifold supports in the 176-support closed pair-XOR census: every one is orientable (`orientable_deg2 = True`) and `Amp = +2^{(sum_v c_v)-E}` exactly;
- the four area-18 Mobius band orbit reps plus boundary loop: all links degree 2, closed, nonorientable, `sum_c=22`, `E=40`, `Amp=-1/262144=-2^{22-40}` (the nonorientable sign is negative for these crosscap-one bands; the theorem above only asserts the orientable sign, which is all that is needed for the positive class).

The degree-4 link mechanism: instrumenting the exact contraction order for either negative support gives three Weingarten matchings at the unique 4-valent link with exact rational contributions `-2^{-30}/3`, `+2^{-31}/3`, `-2^{-30}/3` in units of `1` (equivalently `-1/3221225472`, `+1/6442450944`, `-1/3221225472`), summing to `-2^{-31}`. Unlike the degree-2 links, the degree-4 link is sign-indefinite: two branches are negative and one positive, and the negative branches win by a factor `-1`.

---

## 4. Sharp frontier and C10-L4 synthesis

- **Refuted classes (lattice-embeddable connected supports):**
  (i) boundary-`B0` supports: 128 area-18 Mobius bands with `Amp=-2^{-18}` and negative small-`beta` activity (seed; decomposition here re-verifies the 4 orbit reps and all orbit elements used);
  (ii) closed supports: the two area-32 supports above with `Amp=-2^{-31}` and negative small-`beta` activity.
  Therefore global sign `I_S(beta) >= 0` over all connected lattice-embeddable supports is `COUNTEREXAMPLE`, and closed-support positivity is `COUNTEREXAMPLE`.
- **Proved positive class:** closed orientable edge-manifold supports have `Amp=+2^{(sum c_v)-E}>0` (Theorem 3.1); in particular all closed orientable vertex-manifold lattice surfaces are strictly positive. All 36 manifold supports in the closed pair-XOR census fall in this class and are positive.
- **Minimal missing lemma for the closed manifold restriction:** existence of a closed nonorientable edge-manifold (`m_e=2` all links, `c_v=1`) lattice-embeddable square-plaquette 2-cycle in Z^4. The checked catalogs contain none: the old area<=18 scan's 4 nonorientable edge-manifold reps have boundary `B0`; the 176-support pair-XOR census has 36 manifold supports, all orientable; and no two of the 128 Mobius bands are interior-disjoint (so no Klein-bottle symmetric difference arises from this cohort). If the missing lemma is false (no such lattice surface exists), closed manifold positivity follows from Theorem 3.1; if true, the resulting closed nonorientable surface is a candidate additional negative support to be evaluated. This is a pure finite combinatorial existence question in Z^4.
- **Minimal area:** the negative closed supports found have area 32; all evaluated closed pair-XOR supports of area <32 are positive and the two skipped census supports are unevaluated; smaller closed supports outside the Mobius-pair family were not exhaustively excluded. Minimal closed-negative area is `OPEN`.
- **Cross-thread scope:** (a) the companion norm thread proves weighted Plancherel contraction with sharp `C_w = (sum w_alpha^2)^{1/2}` and refutes unweighted character-`l1` `(CF)_SN` on an SU(2) model class via `phi = sign(cos theta)`; (b) the companion finite-group thread sharpens the Q8 unweighted constant to `7/4` and the counterexample to `a=1, theta_*=1/4, eps=1/11`; (c) the recoupling audit and Mobius seed already refute local and boundary-class coefficient positivity. These results are compatible with the sign verdict here: `(CF)_SN` uses absolute values/weighted norms, so a negative closed support blocks unsigned positive-gas/coefficientwise-positivity arguments but does not by itself break weighted `(CF)_SN`; conversely the weighted-norm obstruction is independent of the sign of any individual support. No actual-Wilson `(CF)_SN`, `(UCA*)`, `(CB0)/(CB1)`, `E`, mass gap or Clay statement is proved; all remain `OPEN`.

---

## 5. Reproduction

From the workspace root:
```
python3 checks.py > checks.log
```
`checks.py` is pure stdlib and reads only the read-only exact evaluator and seed orbit table plus the companion census JSON/log. Expected `SUMMARY: PASS=55 FAIL=0`, exit 0, about 13 s. Sections: A (census consistency: 176 canonical, 174 evaluated, 2 skipped, exactly 2 negative, 172 orientable/positive, 36 manifold all orientable and matching `+2^{(sum c_v)-E}`); B (independent DSU and Gram recomputation of both negatives, topology/connectivity/orientability); C (unique decomposition of each negative into two seed Mobius bands, overlap faces, band amplitude `-2^{-18}` and Cauchy data); D (cube, plane+boundary, `2x2x2` block, two-cube vertex pinch, four Mobius reps); E (three Weingarten branches at the 4-valent link for both negatives); F (exact constants). Helper scripts `analyze_hit.py`, `decompose_hit.py`, `decompose_both.py`, `verify_two_negs.py`, `disjoint_mobius.py`, `test_formula.py`, `test_pinched.py`, `branch_decomp.py` are exploratory read-only utilities retained for audit.

**Final labels.** Negative closed lattice-embeddable amplitudes (`-2^{-31}`), unique Mobius decomposition, Weingarten branch decomposition, finite formula checks: `PROVED` exact finite arithmetic / `COUNTEREXAMPLE` to closed-support positivity in the finite lattice-support class. Orientable closed edge-manifold positivity theorem: `PROVED`. Boundary-`B0` and global lattice-support positivity: `COUNTEREXAMPLE` (boundary seed inherited; closed case new). Closed-manifold nonorientable existence/minimal closed-negative area: `OPEN`. Actual 4D SU(2) Wilson `(CF)_SN`, `(UCA*)`, `(CB0)/(CB1)`, `(UPT)`, seed `E`, mass gap, Clay: `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
