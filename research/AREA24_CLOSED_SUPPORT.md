# Independent certification of a 24-plaquette closed vertex-manifold negative spin-network support

## Integrator card

- **Exact claims and labels.**
  1. `PROVED` (exact finite arithmetic) + `COUNTEREXAMPLE` (closed-support positivity, finite lattice manifold class): there is an explicit connected closed square-plaquette support `S24` in `Z^4` with `24` distinct plaquettes, `V = 25`, `E = 48`, `F = 24`, `chi = 1`, all `48` links of face-degree exactly `2` (edge-manifold), every vertex link a single cycle (`c_v = 1`, hence also vertex-manifold), nonorientable, wrapping-free coordinate span `(3, 2, 2, 3)`, and exact all-fundamental SU(2) amplitude
     `Amp(1/2,...,1/2) = -1/8388608 = -2^{-23} = -2^{C-E}, C = sum_v c_v = 25, E = 48`.
     Two independent clean-room evaluators (degree-2 constraint-cycle contraction and a general 2-state S^3 Haar-tensor contraction) both give `-2^{-23}`; `S24` is also explicitly the mod-2 boundary of the six 3D cubes listed below. The leading all-fundamental term `-2^{-23} rho_{1/2}(beta)^{24}` is negative for every `beta > 0`, and every other spin assignment has cost at least `25`, so analyticity at `beta = 0` gives negative fixed-support activity for all sufficiently small `beta > 0`. This refutes closed-support positivity in the closed edge-manifold and vertex-manifold lattice classes, and supplies an explicit witness to the previously open existence question "is there a closed nonorientable edge-manifold square-plaquette 2-cycle in `Z^4`?" (yes). It lowers the certified area of a closed negative support from `30` (four edge-manifold supports) and `32` (two nonmanifold pair-XOR supports) to `24`. Minimal closed-negative area remains `OPEN`.
  2. `PROVED` (exact finite confirmation; flag resolved): the two previously flagged nonmanifold closed pair-XOR supports at area `32` are independently confirmed: `F = 32`, `V = 32`, `E = 63`, `chi = 1`, link degrees `{2: 62, 4: 1}`, one unique degree-4 link, nonorientable on the 62 degree-2 links, closed (`0` mod-2 boundary), wrapping-free, and exact amplitude `-1/2147483648 = -2^{-31}` reproduced by the independent general Haar-tensor evaluator. The connectivity diagnostic shows both supports are connected through all shared links **and** connected through degree-2 links alone (`1` face-adjacency component in both senses): the degree-4 link is a genuine pinch inside one connected closed support, not two components joined only at a pinch. Vertex-manifold fails only at the degree-4 link endpoints. These supports are accepted as exact finite arithmetic but are superseded by `S24` in both area and manifold cleanliness.
  3. `PROVED` (exact finite confirmation): all four area-30 closed supports from the prior adversarial construction are independently certified: `V = 31`, `E = 60`, `F = 30`, `chi = 1`, all `60` links degree `2`, `c_v = 1` at every vertex (edge- and vertex-manifold), connected, nonorientable, amplitude `-1/536870912 = -2^{-29}`.
  4. `PROVED` (finite evaluator self-tests): unit cube `+1/16`; `2x2x2` block boundary `+1/4194304`; invariance of the area-24 amplitude under translation, face reordering and loop-orientation reversal; corruption control (deleting one face opens the mod-2 boundary).
  5. **Scope guard.** These are finite square-plaquette spin-network supports in `Z^4` with exact all-fundamental coefficient and small-`beta` activity sign. The closed orientable edge-manifold positivity theorem is untouched: `S24` and the area-30 supports are nonorientable (`chi = 1`, `RP^2`). No actual 4D SU(2) Wilson theorem, weighted or unweighted `(CF)_SN`, `(UCA*)`, `(CB0)/(CB1)`, seed `E`, mass gap or Clay statement is claimed; those remain `OPEN`. In particular weighted `(CF)_SN` uses absolute-value/Hilbert-Schmidt norms and is not refuted by a negative support; an unsigned positive-gas/coefficient-positivity argument is refuted.
- **Constants:** `S24`: area `24`, `F = 24`, `E = 48`, `V = 25`, `chi = 1`, `C = sum_v c_v = 25`, amplitude `-2^{-23} = -1/8388608`, span `(3,2,2,3)`, 6-cube 3-chain provenance; area-30: `F = 30`, `E = 60`, `V = 31`, `C = 31`, amplitude `-2^{-29} = -1/536870912`; area-32 flagged: `F = 32`, `E = 63`, `V = 32`, link degrees `{2:62,4:1}`, amplitude `-2^{-31} = -1/2147483648`; cube `+2^{-4}`, `2x2x2` block `+2^{-22}`.
- **Artifacts:** `CLAIM.md`, `REPORT.md`, `quaternion_eval.py` (independent S^3 quaternion-moment evaluator), `spin_eval.py` (independent 2-state constraint-cycle evaluator), `general_eval.py` (independent general 2-state Haar-tensor evaluator, degree 2 and 4), `checks.py`, `checks.log` (`SUMMARY: PASS=42 FAIL=0`). Pure Python 3 standard library, deterministic, exact `Fraction`/integer arithmetic.
- **One-line public summary:** An explicit 24-plaquette closed edge- and vertex-manifold nonorientable spin-network support in `Z^4` has exact amplitude `-2^{-23}`, refuting closed-support positivity for closed lattice surfaces and lowering the certified closed-negative area from 30/32 to 24, while the flagged area-32 pair-XOR supports are independently confirmed with a connected-single-pinch diagnostic.
- **Opening exploited:** the prior closed-support frontier left `OPEN` after boundary-`B0` Mobius negativity and caps/pair-XOR checks; the flagged area-32 nonmanifold pair-XOR hit explicitly marked "not accepted pending independent verification with component/connectivity diagnostic"; the pending area-30 edge-manifold supports; and the pending area-24 six-cube 3-chain boundary certificate (`-2^{-23}`), which had not been independently adjudicated.
- **Ledger item moved:** Campaign C10 item **C10-L4** (spin-network sign/global positivity; Mobius negative amplitudes and closed-support positivity): closed-support positivity moves to `COUNTEREXAMPLE` in the closed edge-manifold **and** vertex-manifold lattice class; the "closed nonorientable edge-manifold 2-cycle" existence lemma is `PROVED` by explicit witness `S24`; certified closed-negative area upper bound sharpens `32 -> 30 -> 24`; the flagged area-32 pair-XOR supports move from `OPEN / NOT ACCEPTED` to `PROVED` finite exact (connected single-pinch, superseded by area 24). **C10-L7** receives independent exact evaluations and 42 PASS / 0 FAIL reproducibility. **C10-L1** receives the finite lattice counterexample to unrestricted positive coefficient/activity assumptions, while weighted `(CF)_SN` remains unaffected and `OPEN`; all actual-Wilson targets remain `OPEN`.

---

## 1. The area-24 certificate `S24`

### 1.1 Explicit 3-chain provenance

Cube notation `(x; md)` means the unit 3D cube at lower vertex `x` in the coordinate hyperplane missing direction `md` (its three face pair directions are the other three coordinates). The six cubes are

```
((-1,3,-2,-3);1)  ((-1,3,-2,-2);1)  ((0,3,-2,-3);1)
((0,3,-2,-3);2)   ((0,3,-2,-2);0)   ((0,3,-2,-2);2)
```

Taking the mod-2 boundary (canceling shared cube faces) gives exactly the following 24 distinct plaquettes `(x;(a,b))`:

```
((-1,3,-2,-3);(0,2))  ((-1,3,-2,-3);(0,3))  ((-1,3,-2,-3);(2,3))  ((-1,3,-2,-2);(0,3))
((-1,3,-2,-2);(2,3))  ((-1,3,-2,-1);(0,2))  ((-1,3,-1,-3);(0,3))  ((-1,3,-1,-2);(0,3))
((0,3,-2,-3);(0,1))   ((0,3,-2,-3);(0,2))   ((0,3,-2,-3);(1,3))   ((0,3,-2,-2);(0,2))
((0,3,-2,-2);(0,3))   ((0,3,-2,-2);(1,2))   ((0,3,-2,-1);(0,1))   ((0,3,-2,-1);(1,2))
((0,3,-1,-3);(0,3))   ((0,3,-1,-2);(1,3))   ((0,4,-2,-3);(0,3))   ((0,4,-2,-2);(0,3))
((0,4,-2,-2);(2,3))   ((1,3,-2,-3);(1,3))   ((1,3,-2,-3);(2,3))   ((1,3,-2,-2);(1,3))
```

Every plaquette orientation is `(x;(a,b)) = x -> x+e_a -> x+e_a+e_b -> x+e_b -> x`; the character trace is invariant under orientation reversal, checked explicitly.

### 1.2 Topology and connectivity diagnostic

`S24` independently verified properties:

- `F = 24` distinct plaquettes, `E = 48` links, `V = 25` vertices, `chi = V - E + F = 1`.
- Every link occurs exactly twice (`link degree histogram {2: 48}`), so mod-2 boundary edges `0` and `S24` is edge-manifold.
- Face adjacency graph through shared links (equivalently through degree-2 links) has `1` connected component.
- Every vertex link graph is a single cycle: `max_v c_v = 1`, `sum_v c_v = C = 25`, so `S24` is vertex-manifold (a closed cubical surface, no pinch link and no pinched vertex).
- Orientation propagation across the 48 degree-2 links is inconsistent (`16` conflicting adjacency checks, `20` links whose two face loops traverse the link with the same reference-direction sign), so `S24` is nonorientable; with `chi = 1` it is a cubical `RP^2`.
- Vertex coordinate span is `(3, 2, 2, 3)`, so it embeds wrapping-free in a bulk box and in an `L >= 4` torus.
- Exact amplitude via the clean-room evaluators: `-1/8388608 = -2^{-23} = -2^{C-E}`.
- Deleting any one plaquette opens the mod-2 boundary; translating, reversing face order, and reversing loop orientation leave the amplitude unchanged.

### 1.3 Why the leading activity is negative

For a support with `F = 24` faces, the character/spin-network expansion of the fixed-support activity has leading term at spin `1/2` on every face

`Amp_S(1/2,...,1/2) rho_{1/2}(beta)^{24} = -2^{-23} rho_{1/2}(beta)^{24}`,

with `rho_{1/2}(beta) = 2 I_2(beta)/I_1(beta) > 0` for every `beta > 0`. Replacing one face spin by `1` raises the spin-index cost from `24` to at least `25`; the finite-support expansion is analytic at `beta = 0`, so the fixed-support activity is strictly negative for all sufficiently small `beta > 0`. This is a closed surface with empty boundary, so it is a genuine closed-support counterexample rather than a fixed-boundary term.

---

## 2. Independent clean-room evaluators

Both evaluators are written from the Haar integral definitions with exact rational/integer arithmetic and import no prior-wave evaluator code.

1. **Degree-2 constraint-cycle evaluator** (`spin_eval.py`). Uses only
   `int U_ab U_cd dU = (1/2) eps_ac eps_bd` and `int U_ab Ubar_cd dU = (1/2) delta_ad delta_bc`.
   Each link contributes a factor `1/2` and two 2-index constraints (`eps` or `delta`) on face-corner indices; every corner variable has constraint degree exactly 2, so contraction decomposes into closed cycles of 2x2 matrix products. Tested on the unit cube (`+1/16`), `2x2x2` block boundary (`+1/4194304`), all four area-30 supports (`-2^{-29}`), and `S24` (`-2^{-23}`).

2. **General 2-state Haar-tensor evaluator** (`general_eval.py`). Embeds SU(2) as `U = x0 e0 + x1 e1 + x2 e2 + x3 e3` with `e0 = I`, `e_a = i sigma_a` on `S^3`, using the exact component moments
   `E[x_a x_b] = delta_ab/4` and `E[x_a x_b x_c x_d] = (delta_ab delta_cd + delta_ac delta_bd + delta_ad delta_bc)/24`.
   It builds the exact 2m-index Haar tensor at each link (`m = 2` factored into the rows/columns, `m = 4` from the 3-pairing component moment) and contracts the 2-state corner network by exact min-fill variable elimination. It reproduces the cube (`1/16`), `S24` (`-2^{-23}`), and both area-32 pair-XOR supports (`-2^{-31}`).

3. **Third independent quaternion evaluator** (`quaternion_eval.py`) builds the exact 4-linear trace tensor of each plaquette directly from quaternion multiplication on `S^3` and contracts link moment tensors by exact integer variable elimination. It reproduces the unit cube (`1/16`); it is retained as an independent consistency route for small supports.

---

## 3. Area-30 and area-32 independent decisions

### 3.1 Area-30 supports (four)

All four explicit supports (a negative area-18 Mobius band plus a face-disjoint 12-face bumped disk along the common boundary) independently verify as:

- `F = 30`, `E = 60`, `V = 31`, `chi = 1`;
- all 60 links degree `2` (edge-manifold), `c_v = 1` at every vertex (vertex-manifold), `C = sum_v c_v = 31`;
- connected face graph; nonorientable orientation propagation;
- exact amplitude `-1/536870912 = -2^{-29} = -2^{C-E}` in both clean-room evaluators.

These are strictly superseded by `S24` (area 24) because `S24` is edge- and vertex-manifold and smaller, but the area-30 certificates remain valid.

### 3.2 Flagged area-32 pair-XOR supports (two)

The two negative canonical pair-XOR supports in the prior 176-support census were flagged as provisional pending independent verification with a component/connectivity diagnostic. Independent analysis gives for both:

- `F = 32` distinct plaquettes, `V = 32`, `E = 63`, `chi = 1`, zero mod-2 boundary;
- link-degree histogram `{2: 62, 4: 1}` with a unique degree-4 link at `(direction 1, tail (1,0,0,0))`;
- face adjacency graph has `1` component through all shared links **and** `1` component through degree-2 links alone: the degree-4 link is an internal pinch in one connected closed support, not a connection between two otherwise disjoint pieces;
- the four faces at the pinch link are indices `(9,22,25,27)` with traversal signs `(-1,-1,+1,+1)` for the first support, and `(9,19,22,24)` with signs `(-1,-1,+1,+1)` for the second;
- orientation propagation on the 62 degree-2 links is inconsistent (nonorientable); vertex-manifold fails only at the two endpoints of the degree-4 link;
- wrapping-free coordinate span `(3,3,3,2)`;
- exact amplitude `-1/2147483648 = -2^{-31} = -2^{V-E}` independently reproduced by the general Haar-tensor evaluator.

Verdict on the flag: **confirmed as exact finite arithmetic** (`COUNTEREXAMPLE` to closed-support positivity for connected nonmanifold closed supports). The component/connectivity diagnostic does not reveal a disconnected-cluster artifact. The result is nevertheless superseded as the primary witness by `S24` (manifold, area 24 vs 32).

---

## 4. Checks and reproducibility

`checks.py` runs deterministically with pure Python 3 standard library and produced `SUMMARY: PASS=42 FAIL=0` (full log in `checks.log`). Sections:

- **A.** Evaluator self-tests: cube `1/16` in both quaternion and 2-state evaluators; `2x2x2` block boundary `1/4194304`; translation/reorder invariance.
- **B.** Area-24 `S24`: 24 distinct plaquettes, closed, all links degree 2, `V/E/F/chi = 25/48/24/1`, connected, nonorientable, every vertex link single cycle (`vertex_manifold`), wrapping-free, exact amplitude `-2^{-23}` from both clean-room evaluators, equality `-2^{C-E}`, provenance as mod-2 boundary of the six cubes, translation/reorder/loop-reversal invariance, boundary-opening corruption test.
- **C.** Four area-30 supports: topology, edge+vertex-manifold, nonorientable, connected, amplitude `-2^{-29}` each.
- **D.** Two flagged area-32 supports: topology, unique degree-4 link, single pinch inside one connected closed support (connected via all links and via degree-2 links alone), nonorientable, wrapping-free, stored amplitude and independent general Haar-tensor evaluator both `-2^{-31}`.

**Final labels.** Area-24 closed vertex-manifold negative support `-2^{-23}`, existence witness to the closed nonorientable edge-manifold 2-cycle lemma, area-30 and area-32 confirmations, evaluator self-tests: `PROVED` exact finite arithmetic / `COUNTEREXAMPLE` to closed-support positivity in the closed lattice-manifold class. Closed orientable edge-manifold positivity theorem: unaffected (`PROVED` in prior work). Minimal closed-negative area: `OPEN` with certified upper bound `24`. Actual 4D SU(2) Wilson `(CF)_SN`, `(UCA*)`, `(CB0)/(CB1)`, `(UPT)`, seed `E`, mass gap, Clay: `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
