# Integrator card - New negative closed area-28 lattice spin-network supports and orientable closed-surface positivity

- **Exact claims / labels:**
  1. `COUNTEREXAMPLE` / `PROVED` finite exact computation (two independent exact evaluators): there exist **64 distinct closed connected lattice-embeddable supports of area 28** in bulk `Z^4`, forming one 64-element lattice-symmetry orbit, each with
     \[
     F=28,\quad V=28,\quad E=55,\quad \chi=1,\quad \text{link degrees } \{2:54,\;4:1\},\qquad
     A_S=-\frac{1}{134217728}=-2^{-27}=-2^{V-E}.
     \]
     Their leading closed-support activity is `-2^{-27}\rho_{1/2}^{28}<0` for all sufficiently small `β>0`. This lowers the certified minimal-negative-area upper bound from **32 to 28**.
  2. `PROVED` finite construction: every one of the 64 area-28 supports is the symmetric difference `S_{32} \triangle \partial C` of a certified negative area-32 support `S_{32}` and the boundary `\partial C` of a unit 3-cube `C` sharing **five** faces with `S_{32}` (explicit representative in `area28_negative_supports.json`; area `32+6-2·5=28`).
  3. `PROVED` (all-area theorem, finite-algebra lemma): let `S` be a finite closed coordinate-plaquette surface in `Z^4` in which every link lies in exactly two faces and the faces admit a coherent orientation (adjacent faces traverse each shared link in opposite directions; every orientable edge-manifold closed surface satisfies this). Then the all-fundamental `SU(2)` spin-network amplitude is
     \[
     A_S=2^{c-E}>0
     \]
     for an integer `c>=1` (with `c=V`, hence `A_S=2^{V-E}`, when every vertex link is a single cycle). In particular **orientable closed edge-manifold supports are positive at every area**; any negative closed support must be non-edge-manifold (a link of degree `>=4`, as in the area-28/32 families) or nonorientable.
  4. `OPEN`: whether 28 is the exact minimal area of a negative closed support; complete all-area sign classification of non-edge-manifold/nonorientable closed supports; and all actual 4D `SU(2)` Wilson existence, mass-gap, `(H2)`, `(O4c)` or Wall-II statements.
- **Scope:** exact finite strong-coupling graph/spin-network algebra on the 4D cubic lattice (wrapping-free bulk sector). No actual 4D continuum or Wilson theorem is claimed.
- **Constants:** new negative closed supports `64`, area `28`, amplitude `-2^-27=-1/134217728`, `V=28, E=55, F=28, χ=1`, link degrees `{2:54, 4:1}`; seed negative closed supports `128`, area `32`, amplitude `-2^-31=-1/2147483648`, `V=32, E=63, F=32, χ=1`, link degrees `{2:62,4:1}`; cube `V=8,E=12,F=6`, amplitude `+1/16=+2^{V-E}`; brick boundary `V=12,E=20,F=10`, amplitude `+1/256=+2^{V-E}`.
- **Files:** `CLAIM.md`, `REPORT.md`, `checks.py`, `checks.log` (11 PASS / 0 FAIL, 2.5 s), `area28_negative_supports.json` (all 64 supports + explicit witness).
- **One-line public summary:** XORing a certified negative closed area-32 lattice spin-network support with a cube boundary sharing five faces produces 64 negative closed area-28 supports of exact amplitude `-2^-27`, while an all-area gluing lemma proves every orientable closed edge-manifold support has positive amplitude `2^{c-E}`.
- **Opening exploited:** the seed closed-support negativity counterexample (128 negative area-32 closed supports obtained from Möbius pairs, whose report left minimal negative area and all-area closed-sign classification `OPEN`) and its seed finite edge-manifold sign audit (0 sign mismatches through area 18).
- **Ledger item moved:** closed-support positivity / minimal-negative-area item - known negative closed-support area bound strengthened from certified upper bound `32` to `28` (`COUNTEREXAMPLE`, exact two-evaluator certificate), and the orientable edge-manifold closed stratum classified all areas as strictly positive (`PROVED`); exact minimality and the non-manifold/nonorientable general classification remain `OPEN`.

---

## 1. Opening exploited -> result -> ledger change

The seed report certified 128 closed connected area-32 supports of amplitude `-2^-31` (two 64-element symmetry orbits) obtained as pairwise XORs of 128 negative area-18 Möbius supports, and left minimal negative area and all-area sign classification `OPEN`. Its finite edge-manifold audit found orientable supports positive and nonorientable supports negative through area 18 with zero sign mismatches.

We reopen the minimal-area boundary by a closed-cycle reduction: for a closed support `S` and a closed 3-cell (unit cube) boundary `\partial C`, the symmetric difference `S \triangle \partial C` is again a closed support of area `F+6-2|S\cap\partial C|`. Exhaustive scan of all adjacent unit cubes over all 128 certified area-32 supports finds exactly 64 pairs with `|S\cap\partial C|=5`. Their XORs are 64 distinct area-28 supports; neither the `k=4` cube scan (area 30) nor any other one-cube XOR yields a negative support. Exact evaluation by both seed evaluators (oriented-epsilon DSU and Gram/Weingarten) gives amplitude `-2^-27` for every one of the 64, equal to `-2^{V-E}`.

Thus the ledger changes: the known negative closed area bound moves `<=32 -> <=28` with an exact certificate; and the orientable closed edge-manifold stratum is now settled all areas by the positivity lemma below.

## 2. All-area orientable closed-surface lemma (`PROVED`)

**Lemma.** Let `S` be a finite set of oriented unit coordinate plaquettes in `Z^4` such that every link is incident to exactly two faces, the mod-2 boundary is empty, and adjacent face orientations induce opposite directions on their shared link. Let `V,E,F` count lattice vertices, links and faces. Then
\[
A_S:=\int_{SU(2)^E}\prod_{f\in F}\operatorname{tr}(U_{\partial f})\,dU=2^{c-E}>0,
\]
where `c` is the number of cycles of the corner-pairing permutation; if every vertex link is connected, `c=V` and `A_S=2^{V-E}`.

**Proof.** Expand each face trace in fundamental indices and integrate link matrices one at a time using the `SU(2)` orthogonality relation
\[
\int_{SU(2)} U_{ij}(U^{-1})_{kl}\,dU=\frac12\delta_{il}\delta_{jk}.
\]
Coherent orientation makes the two occurrences of each link in its two incident face traces carry opposite exponents, so these are the only integrations used (no epsilon tensors arise). Each link integral contributes a factor `1/2` and pairs two face-corner indices; the resulting disjoint index loops each contribute `tr(I_2)=2`. Hence `A_S=(1/2)^E 2^c=2^{c-E}>0`. For a combinatorial closed surface each lattice vertex gives one corner loop, so `c=V`. ∎

**Consequence/obstruction.** Every orientable closed edge-manifold support is positive at all areas. Therefore any negative closed support must be non-edge-manifold (have a link of degree `>=4`) or nonorientable; the new area-28 and seed area-32 families both have exactly one degree-4 link, so the lemma is sharp at the manifold boundary and consistent with all data.

## 3. Explicit area-28 witness and exact checks

Witness (bulk coordinates `(x0,x1,x2,x3; a,b)`; full 64-support list in `area28_negative_supports.json`):
- area-32 seed support `S32` (32 faces) XOR cube boundary `∂C` (6 faces):
  `∂C = {((0,1,0,0),0,1), ((0,1,0,0),0,3), ((0,1,0,0),1,3), ((0,1,0,1),0,1), ((0,2,0,0),0,3), ((1,1,0,0),1,3)}`,
  `|S32 ∩ ∂C| = 5`, and `T = S32 \triangle ∂C` has 28 faces (the 5 common faces cancel; 1 cube face is added). All 64 area-28 supports form one orbit under the 64-element boundary stabiliser of the seed target loop.

`checks.py` (pure standard-library Python, exact `Fraction`/integer arithmetic; imports the seed exact evaluators read-only) logs **11 PASS / 0 FAIL**:
1. 128 seed area-32 supports, all DSU amplitude `-2^-31`.
2. Cube-boundary XOR over all adjacent unit cubes: exactly 64 negative area-28 supports, 0 negative area-30 supports; exactly 64 five-face overlaps.
3. All 64 area-28 supports: closed mod-2 boundary, face-connected, `V=28,E=55,F=28,χ=1`, link degrees `{2:54,4:1}`.
4. Two independent exact evaluators (oriented-epsilon DSU and Gram/Weingarten) both give `-1/134217728=-2^-27=-2^{V-E}` for every one of the 64 supports.
5. One 64-element symmetry orbit; no negative area `<28` from one-cube XOR of the area-28 supports.
6. Orientable controls: cube `A=+1/16=+2^{V-E}`; `1×1×2` brick boundary `A=+1/256=+2^{V-E}`.
7. Explicit witness factorization `S32` + `∂C` -> area-28 support verified and dumped to `area28_negative_supports.json`.

Reproduce from the repository root:
```
python3 checks.py
```

## 4. Scope and what remains open

This is an exact finite spin-network computation on the 4D cubic lattice, wrapping-free sector. It does not prove any actual 4D `SU(2)` Wilson existence, mass-gap, `(H2)`, `(O4c)` or Wall-II statement. Open leaves: exact minimal negative closed area (28 vs smaller via multi-cell reductions), complete sign classification of non-edge-manifold/nonorientable closed supports, and all continuum/actual-Wilson targets.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
