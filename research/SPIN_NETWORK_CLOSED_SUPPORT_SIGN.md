# Closed-support negativity and the exact edge-manifold sign law for SU(2) lattice spin networks

**Public note - principal theme.** This note combines exact finite SU(2) spin-network amplitudes on square-plaquette supports in `Z^4` into a four-class sign verdict and an exact sign theorem for closed edge-manifold supports. All computations are exact rational arithmetic; no continuum, mass-gap, or physical claim is made.

## 1. Verdict on spin-network sign positivity

For a finite connected set `S` of unit square plaquettes in `Z^4`, let `Amp_S(1/2,...,1/2)` be the exact integral of the product of fundamental SU(2) characters around the plaquettes, and let `I_S(beta)` be its character-expansion activity. The following exact amplitudes are negative:

| Class of connected square-plaquette supports in `Z^4` | Exact witness | Topology | Exact amplitude |
|---|---|---|---|
| Boundary-`B0` open supports (mod-2 boundary = straight `2x2` loop) | 4 orbits x 32 = 128 area-18 Mobius bands | `F=18, V=22, E=40, chi=0`, link degrees `{1:8, 2:32}`, nonorientable | `-2^{-18} = -1/262144` (with boundary loop) |
| Closed, edge-manifold, nonorientable | area-24 `RP^2`, boundary of six explicit unit 3-cubes | `F=24, E=48, V=25, chi=1`, every link degree 2, all 25 vertex links single cycles, connected, wrapping-free | `-2^{-23} = -1/8388608` |
| Closed, edge-manifold, nonorientable | four area-30 `RP^2` supports (Mobius band + boundary-`B0` bumped disk) | `F=30, E=60, V=31, chi=1`, every link degree 2, vertex-manifold | `-2^{-29} = -1/536870912` |
| Closed, nonmanifold pinch | two canonical area-32 pair symmetric differences of area-18 bands | `F=32, E=63, V=32, chi=1`, degrees `{2:62, 4:1}`, connected, nonorientable, span `[3,3,3,2]` | `-2^{-31} = -1/2147483648` |

Consequences:

1. **Closed-support positivity is false**, already for closed edge-manifold square complexes (area 24, and also area 30): the leading all-fundamental activity term `Amp_S(1/2,...,1/2) rho_{1/2}(beta)^F` is negative for every `beta>0` (`rho_{1/2} = 2I_2/I_1 > 0`), every other spin assignment has cost at least `F+1`, and analyticity at `beta=0` gives `I_S(beta) < 0` for all sufficiently small `beta > 0`.
2. **Boundary-`B0` positivity is false** (area 18, `-2^{-18}`), as is **global positivity over all connected lattice-embeddable supports**.
3. **Negativity is not confined to nonmanifold pinch links**: the area-24 and area-30 witnesses have every link in exactly two faces and every vertex link a single cycle (genuine closed square-complex surfaces, nonorientable `RP^2`).

Exact verification: the four boundary representatives, both area-32 pinch supports, the area-24 `RP^2` (DSU and Gram evaluators, regenerated from its six defining cubes), all four area-30 `RP^2` supports, and 36 edge-manifold census supports were re-evaluated with exact rational arithmetic; a deterministic 49-check audit passes with 0 failures. A pair-XOR census of the 128 area-18 bands yields 176 canonical closed supports: 174 evaluated (172 positive, 2 negative at area 32), 2 high-complexity unevaluated; all 36 evaluated edge-manifold census supports are positive.

## 2. Exact edge-manifold sign theorem

**Theorem.** Let `S` be a finite mod-2 closed 2-cycle of unit square plaquettes in `Z^4` in which every link is incident to exactly two face sides (link degree 2). For each face `f` and corner `p in Z/4`, form two nodes `R(f,p)` and `C(f,p)`. Join them by edges:

- internal trace: `C(f,p) -- R(f,p+1 mod 4)`, weight `0`;
- for each shared link with occurrences `(f1,p1,s1)` and `(f2,p2,s2)` (`s=+1` forward, `-1` backward along the oriented face loop):
  - if `s1 = -s2`: `R(f1,p1) -- C(f2,p2)` and `C(f1,p1) -- R(f2,p2)`, weight `0`;
  - if `s1 = s2`: `R(f1,p1) -- R(f2,p2)` and `C(f1,p1) -- C(f2,p2)`, weight `+1`.

The resulting graph is 2-regular (a disjoint union of cycles `gamma`). Let `p(gamma)` be the signed sum of edge weights along an oriented traversal of `gamma`, let `C` be the number of cycles, and let `E` be the number of links. Then

```
Amp_S(1/2,...,1/2) = 0                                        if some p(gamma) is odd,
Amp_S(1/2,...,1/2) = (-1)^{sum_gamma p(gamma)/2} * 2^{C-E}       if all p(gamma) are even.
```

Moreover `C = sum_v c_v`, where `c_v` is the number of connected components of the vertex link at `v`.

**Why.** At each link the fundamental SU(2) two-point Haar integral is `(1/2) delta delta` for opposite traversal signs and `(1/2) eps eps` for equal traversal signs. Internal trace contractions join `C(f,p)` to `R(f,p+1)`. Traversing a closed strand cycle contracts `p(gamma)` epsilon tensors: it contributes `0` for odd `p(gamma)` and `(-1)^{p(gamma)/2}` times the index trace `2` for even `p(gamma)`. There are `C` cycles (`2^C`) and `E` link factors `1/2` (`2^{-E}`), giving the formula.

**Corollaries.**

- Every closed **orientable** edge-manifold support (including vertex-pinched orientable supports) is strictly positive: choose opposite traversals at every shared link, all weights are `0`, the sign is `+1`, and `Amp = +2^{C-E} > 0`. Verified on all 36 edge-manifold census supports, the unit cube (`1/16`), the `2x2x2` block boundary (`1/4194304`), and two cubes touching at one vertex (`1/256`).
- Nonorientable edge-manifold supports are not uniformly negative: `RP^2` (`chi=1`) has odd total half-period (`sum p/2 = 1` at area 24, and 3, 5, 7, 9 for the four area-30 supports) and amplitude `-2^{C-E}`; a 50-face cubical Klein bottle (`chi=0`, `C=50`, `E=100`) has even half-period and amplitude `+2^{-50}`.
- The link-degree-2 hypothesis is sharp for the formula: two unit cubes sharing one edge form a connected closed orientable support with one 4-valent link (`F=12, V=14, E=23, C=14`) whose exact amplitude is `+1/256 = 2 * 2^{C-E}`, not `2^{C-E}`.

**Source-audit note.** The statement in an earlier census summary that all 176 canonical closed supports have connected face graph is inaccurate for one support: exactly one evaluated edge-manifold census support has two disconnected components (`F=20, V=24, E=40, chi=4`, amplitude `+1/65536 = +2^{24-40}`). The formula still holds multiplicatively; both negative area-32 supports are connected, and the verdict is unchanged.

## 3. What remains open

- **Higher link multiplicity (`deg >= 4`).** For links of degree `2m >= 4`, the Haar integral is a full `(2m-1)!!`-term Weingarten sum with mixed signs; no exact all-area sign law is known. Negativity already occurs in this class (area-32 pinch support, `-2^{-31}`). Whether an **orientable** closed support with a higher-multiplicity link can have negative amplitude is open: a deterministic finite probe of 1,197 connected closed orientable supports from 2-5 unit 3-cubes with 1-2 degree-4 links (`F <= 18`) found none negative, but it is not exhaustive.
- **Minimal closed-negative area.** Area 24 is certified; exhaustive exclusion of closed negative supports below area 24 is open.
- **All-spin / full-`beta` activity.** Negative leading coefficients establish strict negativity of the fixed-support activity only for sufficiently small `beta > 0`; the full `beta` range and higher-spin dominance are open.
- **Actual 4D SU(2) Wilson theory.** These are exact finite lattice spin-network integrals; no actual-Wilson cumulant bound, terminal-landing map, continuum limit, or mass-gap statement follows here.

**Minimal missing lemma.** An exact all-area sign law for closed square-plaquette 2-cycles in `Z^4` with link multiplicities at least 4 (or a negative orientable witness showing orientability is insufficient outside the edge-manifold class). Inside the edge-manifold class (`deg=2`), the signed-period formula above completely classifies the sign.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
