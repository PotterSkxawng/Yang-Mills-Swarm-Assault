# Closed-manifold spin-network negativity at area 24: a cubical RP^2 support and the signed-cycle sign theorem

## Integrator card

- **Exact claims and labels.**
  1. `PROVED` (exact finite topology) + `COUNTEREXAMPLE` (closed-manifold closed-support positivity, finite lattice-support class): the boundary of the six-cube 3-chain `RP2_CUBES` below is a 24-plaquette square-complex support `S_RP2` in `Z^4` with `F=24`, `E=48`, `V=25`, `chi=1`; every link lies in exactly two plaquettes (all link degrees 2); every one of the 25 vertex links is a single cycle (incident-face counts `{3:12, 4:7, 5:4, 6:2}`, zero pinched vertices); the face graph is connected; orientation propagation is inconsistent (nonorientable); coordinate span is `[3,2,2,3]` (wrapping-free on an `L=8` torus). Hence `S_RP2` is a connected closed square-complex 2-manifold embedded in `Z^4`, homeomorphic to `RP^2`. Its exact all-fundamental amplitude is
     `A(S_RP2) = -1/8388608 = -2^{-23} = -2^{V-E}`,
     independently reproduced by three exact evaluators (oriented-epsilon rollback DSU, Gram/Weingarten projector contraction, quaternion `S^3` moment integration). The leading activity monomial is `-2^{-23} rho_{1/2}(beta)^{24} < 0` for every `beta>0`; every other spin assignment has cost at least 25; analyticity at `beta=0` gives `I_{S_RP2}(beta) < 0` for all sufficiently small `beta>0`. Therefore **closed-support positivity is false in the closed-manifold class** (edge-manifold and vertex-manifold, no pinch link, no pinched vertex), already at area `F=24`. This changes the inherited status "closed manifold positivity OPEN" to `COUNTEREXAMPLE` and improves on the area-32 nonmanifold degree-4-pinch-link examples by removing the nonmanifold link and lowering area by 8.
  2. `PROVED` (exact finite algebra/contraction): **edge-manifold signed-cycle sign theorem.** For any nonempty finite closed square-plaquette support in `Z^4` in which every link occurs in exactly two plaquettes (vertex pinching allowed), form the 2-regular contraction graph `G_S` on the `8F` corner nodes with internal trace edges (`w=0`) and link edges (`w=1` for same-direction link slots, `w=0` for opposite-direction slots), oriented by slot order. Let `gamma` run over the cycles of `G_S`, `C` be their number, and `p(gamma)` be the signed sum of `w`-weights around `gamma`. Then
     `A(S) = 0` if `p(gamma)` is odd for some cycle, and otherwise
     `A(S) = (-1)^{sum_gamma p(gamma)/2} 2^{C-E}`.
     Even cycle periods are independent of traversal orientation, and `sum_gamma p(gamma)/2 mod 2` is independent of face/slot ordering (permuting faces flips both endpoint link edges of each affected link, changing the sum by an even integer). Corollary: `|A(S)| = 2^{C-E}`; if every vertex link is a single cycle (vertex-manifold), then `C = V` and `|A(S)| = 2^{V-E} = 2^{chi-F}` (since `E=2F`).
  3. `PROVED` (exact finite): the naive unsigned version of claim 2 is false. For `S_RP2`, the 25 cycle periods have distribution `{0:16, -2:4, +2:5}`, with `sum p(gamma)/2 = 1` (odd), so the signed theorem predicts `-2^{-23}`, exactly the measured amplitude. An unsigned count of same-direction links per cycle gives parity 0 and would wrongly predict `+2^{-23}`. The inherited naive rule "edge-manifold closed => `+2^{C-E}`" recorded as `FAIL` in the seed's verification log is refuted by this support.
  4. `PROVED` (exact finite computation): **cubical Klein bottle `K = RP^2 # RP^2`.** Gluing two punctured copies of `S_RP2` by a unit-cube tube gives a connected closed vertex-manifold square surface with `F=50`, `E=100`, `V=50`, `chi=0`, nonorientable (Klein bottle), exact amplitude `+1/1125899906842624 = +2^{-50} = +2^{V-E}` (DSU and Gram agree; matching-graph formula agrees). Together with `S_RP2` this shows the closed-manifold amplitude is not a function of orientability alone.
  5. `NUMERICAL` (exact finite censuses) + `OPEN` (all-area proof): the closed connected vertex-manifold samples obey the parity law `A(S) = (-1)^{chi(S)} 2^{V-E}`: `S_RP2` (`chi=1`, negative), `K` (`chi=0`, positive), 51 connected vertex-manifold random samples in `checks.py` (`chi=2`, all positive), and two independent random censuses (`search_vm_1.log`: 270 `chi=2` positive and one `chi=1` negative `-2^{-39}` at `F=40`; `search_vm_2.log`: 261 `chi=2` positive), with zero formula mismatches. A general proof that `sum_v p_v/2 = chi (mod 2)` for every closed connected vertex-manifold square surface is `OPEN`; the signed-cycle theorem already decides every individual support without it.
  6. `PROVED` (exact finite pinched-vertex scope): the theorem covers vertex-pinched edge-manifold supports with `C = sum_v c_v > V`. The six pair symmetric differences of the four negative area-18 Mobius representatives are edge-manifold, orientable and positive; pair `(1766,2102)` has `F=24, E=48, V=25, chi=1`, one pinched vertex, `C=26`, and amplitude `+1/4194304 = +2^{C-E}`. Three deterministic random pinched-vertex samples (`(F,E,V,chi,C) = (26,52,28,2,30), (32,64,35,3,36), (42,84,45,3,46)` with amplitudes `2^{-22}, 2^{-28}, 2^{-38}`) also match `|A|=2^{C-E}` and the signed-period sign.
- **Scope guard.** All statements are exact finite square-plaquette spin-network support integrals in `Z^4` at fundamental spin `1/2` on every face. No actual 4D SU(2) Wilson theorem is claimed: `(CF)_SN`, `(UCA*)`, `(CB0)/(CB1)`, seed `E`, mass gap, and Clay remain `OPEN`. The negative amplitude concerns termwise/unweighted sign positivity and small-`beta` activity positivity; weighted absolute-value `(CF)_SN` norms are unaffected. Global minimality of the closed-negative area (24 is the smallest found and certified) is `OPEN`.
- **Constants.** `A(S_RP2) = -2^{-23} = -1/8388608`; `V=25`, `E=48`, `F=24`, `chi=1`; link-degree histogram `{2:48}`; 25/25 vertex links single cycles; vertex incident-face histogram `{3:12, 4:7, 5:4, 6:2}`; cycle-period distribution `{-2:4, 0:16, +2:5}`; `sum p/2 = 1`; bounding-box widths `[3,2,2,3]`; `A(K) = +2^{-50} = +1/1125899906842624`, `(F,E,V,chi)=(50,100,50,0)`; unit cube `+2^{-4}=1/16`; `1x1x2` brick `+2^{-8}=1/256`; `2x2x2` block `+2^{-22}=1/4194304`; pinched Mobius pair-XOR `(1766,2102)` amplitude `+2^{-22}=1/4194304`, `C=26`; second random `chi=1` RP^2 `F=40` amplitude `-2^{-39} = -1/549755813888`.
- **Files.** `CLAIM.md`, `REPORT.md`, `checks.py`, `checks.log` (`SUMMARY: PASS=68 FAIL=0`, 10.83 s); auxiliary censuses `search_vm.py` with `search_vm_1.log`, `search_vm_2.log`; construction finder `klein.py` with `klein.log`. Read-only inputs: archived earlier report `exact_eval.py` and `tables/orbit_amps18.csv`, archived earlier report `qmoment_eval.py`, earlier report `min_neg.json` provenance check, earlier report and earlier report reports.
- **One-line public summary.** A 24-plaquette cubical RP^2 support in Z^4 has exact all-fundamental SU(2) amplitude `-2^{-23}`, refuting closed-manifold spin-network positivity, with an exact signed-cycle sign theorem for all closed edge-manifold square-plaquette supports and a `+2^{-50}` cubical Klein bottle.
- **Opening exploited.** The unreported earlier report wildcard artifact: its `min_neg.json` / `inspect24.log` / `logs/analyze_neg.log` / `logs/verify.log` contain a six-cube 3-chain boundary with `F=24, E=48, V=25, chi=1` and amplitude `-2^{-23}`, with no `REPORT.md`; its naive `+2^{C-E}` theorem showed `FAIL=3`, and its subset census crashed before finishing. This slot independently reconstructs, certifies, and generalizes that opening.
- **Ledger item moved.** `C10-L4` (spin-network sign/global positivity; Mobius negative amplitudes and closed-support positivity): closed-manifold closed-support positivity moves from `OPEN` to `COUNTEREXAMPLE` in the finite lattice-support class (certified area-24 RP^2, exact `-2^{-23}`), and the all-area edge-manifold sign question left `OPEN` by earlier report §2.3 is resolved by the signed-cycle theorem. `C10-L7` receives the reproducible 68-check certificate; `C10-L1` receives a stronger closed-lattice counterexample to termwise positive-amplitude/activity assumptions (weighted `(CF)_SN` unaffected). Actual-Wilson targets are unchanged and remain `OPEN`.

---

## 1. The area-24 closed-manifold RP^2 support

### 1.1 Construction

A cubical 3-chain is a finite set of unit 3-cubes `((x, md))`, where `x in Z^4` is the lower corner in the three directions other than `md`; its six faces are the six unit plaquettes. The mod-2 boundary is the symmetric difference of the cube faces. Take the six cubes

```
((-1,3,-2,-3),1)  ((-1,3,-2,-2),1)  ((0,3,-2,-3),1)
((0,3,-2,-3),2)   ((0,3,-2,-2),0)   ((0,3,-2,-2),2)
```

Their mod-2 boundary (all faces occurring an odd number of times) is exactly 24 distinct plaquettes:

```
((-1,3,-2,-3),0,2) ((-1,3,-2,-3),0,3) ((-1,3,-2,-3),2,3) ((-1,3,-2,-2),0,3)
((-1,3,-2,-2),2,3) ((-1,3,-2,-1),0,2) ((-1,3,-1,-3),0,3) ((-1,3,-1,-2),0,3)
((0,3,-2,-3),0,1)  ((0,3,-2,-3),0,2)  ((0,3,-2,-3),1,3)  ((0,3,-2,-2),0,2)
((0,3,-2,-2),0,3)  ((0,3,-2,-2),1,2)  ((0,3,-2,-1),0,1)  ((0,3,-2,-1),1,2)
((0,3,-1,-3),0,3)  ((0,3,-1,-2),1,3)  ((0,4,-2,-3),0,3)  ((0,4,-2,-2),0,3)
((0,4,-2,-2),2,3)  ((1,3,-2,-3),1,3)  ((1,3,-2,-3),2,3)  ((1,3,-2,-2),1,3)
```

These 24 faces coincide with the `min_neg.json` artifact of the seed (checked in `checks.py`).

### 1.2 Topology and manifold certificate (`PROVED`, exact finite)

Using the standard square-complex incidence:

- `F=24`, `E=48` links, `V=25` vertices; every link occurs in exactly **2** plaquettes (`deg={2:48}`), so the support is mod-2 closed and edge-manifold.
- Face adjacency through shared links has **1** connected component.
- At each vertex `v`, the vertex link `L_v` is the multigraph on incident faces whose edges are the links at `v`; every incident face has degree 2 in `L_v`. The certificate finds **25 of 25** vertex links connected with all degrees 2, i.e. single cycles (no pinched vertices), with incident-face counts `{3:12, 4:7, 5:4, 6:2}`.
- Therefore the geometric realization is a closed 2-manifold (every vertex neighborhood is a disk; distinct unit plaquettes of the cubical grid meet only along faces, edges, or vertices, and the single-cycle vertex links exclude pinching). It is embedded in the cubical complex of `Z^4`.
- Orientation propagation along links (`eps_f = -eps_g` at an opposite-traversal link, `eps_f = eps_g` at a same-direction link) reaches all 24 faces and hits a contradiction, so the surface is **nonorientable**.
- Euler characteristic `chi = V - E + F = 25 - 48 + 24 = 1`. A connected closed surface with `chi=1` is nonorientable; by the classification of closed surfaces it is homeomorphic to **`RP^2`**.
- Vertex coordinate widths are `[3,2,2,3]`, so the support is wrapping-free on an `L=8` torus and fits in a `3x2x2x3` box.

Corruption controls: removing one plaquette makes the boundary nonempty and the exact amplitude 0; the single-plaquette amplitude is 0; the amplitude is invariant under face shuffling, face reversal, and translation by `(5,-4,3,2)`.

### 1.3 Exact amplitude (`PROVED`, three independent evaluators)

With `plaq_loop(x,a,b)` and the exact SU(2) Haar contraction evaluators of the archived earlier report/earlier report modules, the all-fundamental amplitude `A(S_RP2) = int prod_{f in S_RP2} chi_{1/2}(W_f) dU` equals:

| evaluator | method | value |
|---|---|---:|
| DSU (`exact_eval.fund_integral_dsu`) | oriented-epsilon rollback potentials mod 4 | `-1/8388608` |
| Gram (`exact_eval.fund_integral_gram`) | Weingarten/Gram projector inversion | `-1/8388608` |
| quaternion moment (`qmoment_eval.eval_network`) | direct `S^3` Haar polynomial moments | `-1/8388608` |

and `-1/8388608 = -2^{-23} = -2^{V-E}` since `V-E = 25-48 = -23`. The three evaluator runtimes in the log are about `0.0004 s`, `0.0006 s`, and `2.3 s`. The quaternion evaluation uses neither epsilon nor Gram projectors.

### 1.4 Consequence for the support activity (`COUNTEREXAMPLE` in the finite class)

As in the inherited finite-support character expansion, the activity of a support `S` with `F` faces is

`I_S(beta) = sum_{j_f >= 1/2} A_S(j_f) prod_{f in S} rho_{j_f}(beta)`, with `rho_{1/2}(beta) = I_2(beta)/I_1(beta) > 0` for `beta>0` (positive Bessel coefficients), and the spin-assignment cost is `sum_f 2 j_f`. For `S_RP2`:

- the all-fundamental assignment `j_f = 1/2` for all 24 faces has cost 24 and coefficient `A_S(1/2,...,1/2) = -2^{-23} < 0`; its leading monomial `-2^{-23} rho_{1/2}(beta)^{24}` is negative for every `beta>0`;
- every other spin assignment raises the cost to at least 25, and `rho_{3/2}/rho_{1/2} -> 0` as `beta -> 0`;
- the finite-support expansion is analytic at `beta=0`, so `I_{S_RP2}(beta) = -2^{-23} rho_{1/2}(beta)^{24}(1 + O(beta)) < 0` for all sufficiently small `beta>0`.

Hence **closed-support positivity fails for connected closed lattice-embeddable manifolds**, not merely for nonmanifold supports: the area-24 support is edge-manifold and vertex-manifold (no degree-4 link, no pinched vertex). The earlier area-32 negative supports carry one degree-4 pinch link and are nonmanifold; the present support is strictly inside the closed-manifold class left `OPEN` by prior work.

---

## 2. Edge-manifold signed-cycle sign theorem

### 2.1 Contraction graph

Let `S` be a nonempty finite set of distinct unit plaquettes in `Z^4`, with every link occurring in exactly two plaquette slots (edge-manifold; vertices may be pinched). Orient each plaquette as in `plaq_loop(x,a,b)`: at corner position `p=0,1,2,3` there are nodes `R(f,p)` (row at the start of slot `p`) and `C(f,p)` (column at the end of slot `p`), numbered `2(4f+p)` and `2(4f+p)+1`. Define the multigraph `G_S` on the `8F` nodes with edges:

- **internal trace edges** `C(f,p) -- R(f,p+1 mod 4)` with weight `w=0`, for every face `f` and position `p` (`4F` edges);
- for every link `l` with two slots `(f,p,s_f)`, `(g,q,s_g)` in face order:
  - if `s_f != s_g` (opposite traversal directions): edges `R(f,p) -- C(g,q)` and `C(f,p) -- R(g,q)`, both `w=0`;
  - if `s_f = s_g` (same traversal direction): edges `R(f,p) -- R(g,q)` and `C(f,p) -- C(g,q)`, both `w=1`, stored oriented from the earlier slot `f` to the later slot `g`.

Every node has degree 2: `R(f,p)` has one internal edge and one link edge from slot `p`; `C(f,p)` has one internal edge and one link edge from slot `p`. Thus `G_S` is a disjoint union of cycles (2-cycles allowed if parallel edges occur).

For a cycle `gamma`, choose a traversal direction and define its **period**

`p(gamma) = sum_{e in gamma} eps_e w_e in Z`,

where `eps_e = +1` if `e` is traversed along its stored orientation and `-1` otherwise. Internal edges have `w=0` and contribute nothing.

### 2.2 Theorem and proof (`PROVED`)

**Theorem (edge-manifold signed-cycle sign theorem).** Let `S` be a finite nonempty closed square-plaquette support in `Z^4` in which every link occurs in exactly two plaquettes. Let `C` be the number of cycles of `G_S` and `E` the number of links. Then

`A(S) = 0` if `p(gamma)` is odd for at least one cycle `gamma`, and otherwise

`A(S) = (-1)^{sum_gamma p(gamma)/2} 2^{C-E}`.

**Proof.** In the exact SU(2) contraction (`fund_integral_dsu`), each link with `m=2` slots has a unique matching and weight `1/2! = 1/2`; each face trace contributes the internal `w=0` edges; a link with opposite traversal signs contracts `R_f` with `C_g` and `C_f` with `R_g` (`w=0`), while a link with equal signs contracts `R_f` with `R_g` and `C_f` with `C_g` (`w=1`, representing the pseudoreal epsilon pairing). Since every link has a unique matching, there is no branching: the amplitude is `2^{-E}` times the product of the determinant factors of the unique solution of the potential system `phi(v) - phi(u) = w_e (mod 4)` on the 2-regular graph `G_S`.

Process the edges of each cycle in order, maintaining potentials mod 4 along the forest. Each cycle is closed by its last edge `e = (u,v)` with stored weight `w_e`. The consistency defect is `q = w_e - (phi(v)-phi(u)) (mod 4)`, which equals `p(gamma)` up to sign (the sum of the signed weights around the cycle). If `q` is odd (`1` or `3`), the edge insertion returns 0; because there is no branching, the whole amplitude is 0. If `q = 0 (mod 4)`, the cycle contributes `+2`; if `q = 2 (mod 4)`, it contributes `-2`. Thus each cycle contributes `2(-1)^{p(gamma)/2}` when `p(gamma)` is even, and the product over all cycles times `2^{-E}` gives `(-1)^{sum p(gamma)/2} 2^{C-E}`. ∎

**Well-definedness.** Reversing the traversal direction of a cycle sends `p(gamma)` to `-p(gamma)`; for even `p(gamma)`, `(-1)^{-p/2} = (-1)^{p/2}`, so each cycle's sign factor is orientation-independent. Permuting the face list reverses the stored orientation of both link edges (`R-R` and `C-C`) at the two endpoints of every affected link. These two edges lie at distinct lattice endpoints `v != w` (link edges at a vertex connect only corner nodes at that vertex, so `G_S` splits over vertices). Each reversed `w=1` edge changes the period of its cycle by `±2` (if the edge is present; `0` otherwise), so `sum_gamma p(gamma)/2` changes by a sum of two `±1` terms or 0, an even integer. The total sign is therefore independent of face/slot ordering. ∎

### 2.3 Corollaries and application to `S_RP2`

- Since every factor is `+2` or `-2`, `|A(S)| = 2^{C-E}` whenever `A(S) != 0`.
- Vertex splitting: internal edges and link edges at a lattice vertex stay within that vertex's corner nodes, so the cycles of `G_S` are in bijection with the cycles of all vertex links `L_v`; thus `C = sum_v c_v`, where `c_v` is the number of connected components of `L_v` (each a cycle). If the support is vertex-manifold (`c_v=1` for every `v`), then `C=V`, and since `E=2F` for a closed edge-manifold support, `|A(S)| = 2^{V-E} = 2^{chi-F}`.
- For `S_RP2`: `G_S` is 2-regular on 192 nodes with `C=25` cycles and `E=48`. Period distribution: `p=0` on 16 cycles, `p=-2` on 4 cycles, `p=+2` on 5 cycles. All periods are even and `sum p/2 = -4 + 5 = 1`, so the theorem gives `(-1)^1 2^{25-48} = -2^{-23}`, exactly matching DSU, Gram, and QMOMENT. An unsigned count of same-direction links per cycle, `r(gamma)` (the number of `w=1` edges), gives `sum_gamma r(gamma)/2` even (parity 0), predicting `+2^{-23}` and failing; the signs of the periods are essential.
- Hence the seed's naive theorem "edge-manifold closed => `+2^{C-E}`" is false; the signed periods are essential. The theorem supplies the all-area edge-manifold sign reduction left `OPEN` after the through-area-18 finite scan and the earlier report unfinished attempt.

---

## 3. Cubical Klein bottle and the chi-parity census

### 3.1 Construction and exact amplitude (`PROVED`, finite exact)

Let `f0 = ((-1,3,-2,-3),0,2)` be the plaquette of `S_RP2` in the `(x_0,x_2)` plane with normal coordinates `(x_1,x_3)=(3,-3)`. Define the lattice isometry `g` acting on the normal coordinates by `(x_1,x_3) -> (-x_1+5, x_3)` (leaving `x_0,x_2` unchanged). Then `g(f0) = f0 - e_1 = ((-1,2,-2,-3),0,2)` and `g(S_RP2)` is vertex-disjoint from `S_RP2` except for the intended gluing. Remove `f0` from the first copy and `g(f0)` from the second, and add the four lateral faces of the unit cube spanning `[x, x+e_0+e_2]` between the two square holes:

```
((-1,2,-2,-3),0,1)  ((-1,2,-1,-3),0,1)  ((-1,2,-2,-3),2,1)  ((0,2,-2,-3),2,1)
```

(the faces are generated in `checks.py` by `klein_bottle`; direction pairs are kept in the order used there, and `plaq_loop` accepts any ordered pair). The result `K` has:

- `F=50`, `E=100`, `V=50`, `chi=0`; every link degree 2; all 50 vertex links single cycles (no pinched vertices); connected; nonorientable;
- exact amplitude `+1/1125899906842624 = +2^{-50} = +2^{V-E}` by DSU and by Gram;
- matching-graph formula `C=50`, all cycle periods even, `sum p/2` even (in fact 0 mod 2), predicting `+2^{-50}`.

Topologically `K` is the connected sum of two `RP^2`'s, i.e. the Klein bottle. It is a second certified closed-manifold support in the `chi=0` class and demonstrates that closed-manifold negativity is not simply "all nonorientable surfaces are negative".

### 3.2 Chi-parity law: finite evidence and `OPEN` proof

The observations above suggest the law

`A(S) = (-1)^{chi(S)} 2^{V-E}` for every closed connected vertex-manifold square surface `S` in `Z^4`.

Evidence (all exact, deterministic):

| support class | `chi` | count | sign / amplitude | source |
|---|---:|---:|---|---|
| unit cube, `1x1x2` brick, `2x2x2` block boundaries | 2 | 3 | positive `+2^{V-E}` | `checks.py` |
| Mobius pair-XORs (vertex-manifold) | 2 | 5 | positive `+2^{V-E}` | `checks.py` |
| random closed connected vertex-manifold census | 2 | 51 | positive `+2^{V-E}` | `checks.py` |
| `S_RP2` | 1 | 1 | negative `-2^{-23}` | `checks.py` |
| Klein bottle `K` | 0 | 1 | positive `+2^{-50}` | `checks.py` |
| random vertex-manifold census, seed 1 | 2 / 1 | 270 / 1 | all positive / negative `-2^{-39}` (`F=40`) | `search_vm_1.log` |
| random vertex-manifold census, seed 2 | 2 | 261 | positive | `search_vm_2.log` |

All `chi=2` samples are orientable (necessarily positive); `S_RP2` and the `F=40` support are nonorientable `chi=1` and negative; the Klein bottle is nonorientable `chi=0` and positive. The finite pattern is exact, but a proof that the mod-2 cycle-period sum `sum_gamma p(gamma)/2` equals `chi(S) mod 2` for every closed vertex-manifold square surface is not obtained here and is left `OPEN`. The signed-cycle theorem itself (`PROVED` above) decides every support without the parity law.

Pinched-vertex edge-manifold supports do not obey the vertex-manifold parity statement: the orientable Mobius pair-XOR `(1766,2102)` has `chi=1` (odd) yet positive amplitude `+2^{C-E}` with `C=26 > V=25`, and the random pinched samples have `chi=2` or `3` with positive amplitudes `2^{C-E}`. This is consistent with the general theorem, which uses `C = sum_v c_v`, not `V`.

---

## 4. Censuses, minimality, and reproduction

- **`checks.py`** (pure Python 3 stdlib; read-only archived evaluators) runs all certification checks in 10.83 s: `SUMMARY: PASS=68 FAIL=0`. Sections: (A) 24-face support, closure, link degrees, topology, vertex-link cycles, nonorientability, span, provenance, corruption; (B) three-evaluator amplitude, `-2^{-23}`, reorder/translation invariance; (C) matching graph and signed periods on `S_RP2`; (D) cube/brick/block/Mobius pair-XOR/4-fold XOR fixtures and deterministic random edge-manifold and pinched-vertex censuses (80 edge-manifold samples, 0 mismatches; 3 dedicated random pinched-vertex samples, all `C>V`, `|A|=2^{C-E}`, formula matches); (E) Klein bottle construction and amplitude; (F) topology and scope guards.
- **`search_vm.py`** runs random 3-chain censuses with exact DSU cross-validation; `search_vm_1.log` (seed 1, 5000 trials, 5000/451 edge-manifold/437 vertex-manifold: `mism=0`, 14 pinched all `|A|=2^{C-E}`, `chi` histogram `{2:270, 1:1}`, one negative `-2^{-39}` at `F=40`) and `search_vm_2.log` (seed 2, 5000 trials, `mism=0`, `chi={2:261}`, all positive).
- **Subset census of the seed cluster** (`earlier report/logs/analyze_neg.log`, read-only): all 1023 nonempty subsets of the ten-cube cluster containing `S_RP2`'s six cubes were evaluated; 16 are negative, and the minimal negative subset has 6 cubes = our 24-face RP^2 (subsets with 7 and 8 cubes give 28/32-face negatives, etc.). Together with the random censuses (no negative below `F=24`), area 24 is the smallest closed-negative area found; a global lower-bound proof over all lattice supports is `OPEN`.
- **`klein.py`** reproduces the construction search and first manifold candidate (`klein.log`); `checks.py` hard-codes the verified parameters (`f0`, `c=1`, `sdir=-1`, `M=(-1,0,0,1)`) and rebuilds `K` cleanly.

## 5. Ledger change and relation to prior work

- **C10-L4.** `OPEN (closed manifold positivity)` -> `COUNTEREXAMPLE` in the closed-manifold finite lattice-support class: connected closed square-complex RP^2 (`F=24`, `V=25`, `E=48`, `chi=1`), all links degree 2, all vertex links single cycles, exact amplitude `-2^{-23}`; small-`beta` activity strictly negative. The signed-cycle theorem resolves the all-area edge-manifold sign question. The earlier area-32 nonmanifold pinch-link counterexamples remain valid in their own class; this is a strictly stronger closed-manifold result.
- **earlier report §2.3 connection.** Its `OPEN` all-area edge-manifold sign theorem (missing orientation-sign reduction for arbitrary vertex links) is supplied here by the cycle-period theorem; its observed `+2^{V-E}` for vertex-manifold supports is the magnitude/sign corollary of the theorem, and there was no contradiction with `S_RP2` (which is `chi=1`, nonorientable, and negative).
- **earlier report relation.** Its 176-support pair-XOR census found negative closed supports at area 32 with one degree-4 pinch link and left closed manifold positivity `OPEN`; our `S_RP2` is nonmanifold-free and smaller in area. Its 36 edge-manifold pair-XORs were stated orientable/positive; the six representative pairs tested here are all orientable and positive (one vertex-pinched, `C=26>V=25`). No claim about the skipped two area-36 pair-XOR supports is made.
- **earlier report seed erratum.** Its naive theorem "edge-manifold closed => `+2^{C-E}`" (and its unsigned local parity) is false; its `logs/verify.log` `FAIL=3` records this, and `analyze_neg.log` crashed on a string/Fraction sort bug. Credit for discovering the six-cube support and the `-2^{-23}` amplitude belongs to the earlier report artifacts; this report reconstructs and certifies it independently and supplies the correct signed-cycle theorem, topology, Klein bottle, and scope verdict.
- **Actual-Wilson scope.** No actual 4D SU(2) Wilson statement is claimed. In particular, `(CF)_SN`, `(UCA*)`, `(CB0)/(CB1)`, seed `E`, mass gap, and Clay remain `OPEN`; weighted absolute-value `(CF)_SN` unaffected; the counterexample concerns unweighted/termwise positive-activity assumptions in the finite closed-support lattice class.

## 6. Reproduction

From the slot directory, pure Python 3 stdlib:

```
python3 checks.py > checks.log          # SUMMARY: PASS=68 FAIL=0
python3 search_vm.py 1 5000 14 > search_vm_1.log
python3 search_vm.py 2 5000 14 > search_vm_2.log
python3 klein.py > klein.log
```

Read-only inputs: earlier report `src/exact_eval.py`, earlier report `tables/orbit_amps18.csv`, earlier report `qmoment_eval.py`, earlier report `min_neg.json`; no files outside this slot were modified.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
