# First Closed Lattice-Embeddable Negative Spin-Network Support (Area-24 RP²) and an Exact Magnitude Law

## Result card

- **Counterexample (closed-support positivity).** An explicit connected closed cubical `RP²` in `Z⁴` made of 24 unit square plaquettes has exact all-fundamental SU(2) spin-network amplitude
  `Amp_{1/2}(S24) = -1/8388608 = -2^{-23} = -2^{25-48}`,
  reproduced exactly by three independent rational evaluators (oriented-epsilon DSU, Gram/Weingarten projectors, quaternion `S³` Haar moments). It refutes global closed-support positivity `Amp_{1/2}(S) ≥ 0` and the claim that closed connected support activities are nonnegative for small `β>0`.
- **Theorem (exact magnitude law).** For any finite set `S` of axis-aligned square plaquettes in `Z⁴` in which every lattice link lies in exactly two plaquettes,
  `|Amp_{1/2}(S)| = 2^{C(S)-|E(S)|}`,
  where `C(S) = Σ_v c_v` is the number of cycles in the local face-corner link graph at vertices. The sign is a nontrivial `±1` Z₄/orientation invariant, not always positive (`S24`: `C=25=V`, sign `−`).
- **Certified finite census.** Among the 1023 nonempty subsets of a 10-cube 3-chain containing `S24`, exactly 16 boundaries have negative amplitude (areas 24-42; unique minimum 24 is `S24`). A deterministic random audit of 250 closed 3-chain boundaries (86 link-degree profiles, including degree-4/6 seam links) found 249 positive and 1 negative. All 60 random closed edge-manifold supports tested satisfy the magnitude law.
- **Scope.** Exact finite SU(2) fundamental-character lattice integrals on `Z⁴` square-plaquette supports and the small-`β` connected closed-support activity. No actual 4D SU(2) Wilson `(CF)_SN`/`(UCA*)`/`(CB0)/(CB1)`/`E` or mass-gap claim is made; those remain open.

## 1. Explicit negative closed support

The six unit 3-cubes in `Z⁴` are listed as `(base vertex x, missing coordinate m)`, meaning the cube spans `x + [0,1] e_d` for `d ≠ m`:

```
((-1,3,-2,-3),1) ((-1,3,-2,-2),1) ((0,3,-2,-3),1)
((0,3,-2,-3),2) ((0,3,-2,-2),0) ((0,3,-2,-2),2)
```

`S24` is the mod-2 symmetric difference of their six cube boundaries. Its 24 plaquettes `(base x, plane (a,b))` are:

```
((-1,3,-2,-3),0,2) ((-1,3,-2,-3),0,3) ((-1,3,-2,-3),2,3)
((-1,3,-2,-2),0,3) ((-1,3,-2,-2),2,3) ((-1,3,-2,-1),0,2)
((-1,3,-1,-3),0,3) ((-1,3,-1,-2),0,3) ((0,3,-2,-3),0,1)
((0,3,-2,-3),0,2) ((0,3,-2,-3),1,3) ((0,3,-2,-2),0,2)
((0,3,-2,-2),0,3) ((0,3,-2,-2),1,2) ((0,3,-2,-1),0,1)
((0,3,-2,-1),1,2) ((0,3,-1,-3),0,3) ((0,3,-1,-2),1,3)
((0,4,-2,-3),0,3) ((0,4,-2,-2),0,3) ((0,4,-2,-2),2,3)
((1,3,-2,-3),1,3) ((1,3,-2,-3),2,3) ((1,3,-2,-2),1,3)
```

Certified properties (all exact):
- every lattice link is in exactly 2 plaquettes: link-degree histogram `{2:48}`, `E=48`;
- face connectivity is one component; `V=25`, `F=24`, `χ=V−E+F=1`;
- each vertex link graph is a single cycle (25 local cycles, one per vertex); incident-face histogram `{3:12,4:7,5:4,6:2}`; lattice vertex-degree histogram `{6:12,8:7,10:4,12:2}`;
- orientation propagation on shared links is inconsistent, so the closed connected 2-manifold is nonorientable, hence `RP²`;
- exact amplitude `-1/8388608` by three independent exact evaluators; invariant under random face-loop reorderings.

Because all 24 faces are connected by degree-2 links (one spin patch, no boundary/free patch), all faces carry one common spin in the character expansion. Thus the connected closed-support activity is

```
I_{S24}(β) = -(1/8388608) ρ_{1/2}(β)^{24} + O(ρ_1(β)^{24}) < 0
```

for all sufficiently small `β>0`. This is the first closed lattice-embeddable connected support with negative all-fundamental amplitude, refuting closed-support positivity.

## 2. Magnitude law

Let `S` be a finite set of axis-aligned square plaquettes in `Z⁴` with every link in exactly two plaquettes. In the exact Z₄ constraint evaluation, every link has one matching and scalar weight `1/2! = 1/2`; loop trace relations identify nodes at the same lattice vertex, so the constraint graph decomposes over vertices into the local graphs `G_v`. Each `G_v` has degree 2 at every face-corner, hence is a disjoint union of `c_v` cycles. Each cycle contributes factor `±2` (DSU holonomy `0` or `2 mod 4`), giving `|Amp| = 2^{C(S)} 2^{-|E|} = 2^{C(S)-|E|}`.

The number `M` of links whose two incident faces traverse them in the same direction is always even: the oriented face-boundary sum is `2z` with `z` an integer 1-cycle supported on those `M` links, and its mod-2 reduction is a 1-cycle in the bipartite cubic lattice `Z⁴`, which has an even number of edges. However sign is not determined by `M`: `S24` has `M=20` even and amplitude negative. Any sign rule `sign=(-1)^M` is false; the sign is the product of the Z₄ cycle holonomies.

Checks include: unit cube `1/16=2^{8-12}`; 1×1×2 brick `1/256=2^{12-20}`; 2×2×2 block boundary `1/4194304=2^{26-48}`; open Möbius plus boundary loop `-1/262144`; capped Möbius (18 faces, degree `{2:34,4:1}`) `+1/65536`; six pairwise XORs and 4-fold XOR of the four area-18 Möbius orbits (closed edge-manifold, positive, amplitudes `1/1024` to `1/16777216`). Controlling corruptions (remove one cube face, add an isolated plaquette) break closedness and give integral 0.

## 3. Reproduction and scope

The verification script is pure Python 3 standard library plus a read-only import of the exact SU(2) evaluator; it prints `SUMMARY: PASS=58 FAIL=0` in about 20 seconds. It certifies the topology and three-evaluator amplitude of `S24`, the magnitude law controls, the 1023-subset census (16 negatives, minimum area 24), the 250-support random audit (249 positive, 1 negative), the 60-support edge-manifold sample, and corruption/order-invariance controls.

Impact: negative lattice-embeddable closed supports now exist at area 24; the global-positivity/small-β positive-gas route is obstructed, and absolute-value norm methods are required. This does not refute the finite cube/seam classes previously checked, nor any actual 4D SU(2) Wilson `(CF)_SN`, `(UCA*)`, `(CB0)/(CB1)`, `E`, or mass-gap statement, which remain open. References are internal exact spin-network evaluation lineage (DSU/Gram and quaternion-moment evaluators) and the area-18 Möbius support data; no external material is used.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
