# Closed support positivity is false at area 24: certified RP² negative spin-network support, exact closed edge-manifold sign law, and C10-L4 verdict

## Integrator card

- **Ledger item moved:** C10-L4 - "Spin-network sign/global positivity; Möbius negative amplitudes and closed-support positivity". Cross-thread synthesis plus clean-room exact computation.
- **Opening exploited:** the post-ledger spin-network sign record left un-reconciled at the launch of this wave: (i) boundary-`B0` Möbius-band negatives at area 18 (`-2^-18`); (ii) the pair-gluing census of closed supports with two negative area-32 nonmanifold pinch-link supports (`-2^-31`); (iii) four area-30 closed edge-manifold nonorientable RP² negatives (`-2^-29`); (iv) the area-24 cubical RP² `S24` (`-2^-23`) and magnitude law in a wildcard report that the final campaign ledger and the independent referee did not integrate; (v) the orientable closed edge-manifold positivity theorem; (vi) the post-ledger area-40 vertex-manifold nonorientable negative search (`-2^-39`); and (vii) conflicting stale status lines saying "closed-support positivity OPEN", "closed manifold subclass OPEN", and "minimum negative area 30 or 32".
- **Result -> ledger status change:** **closed-support positivity moves `OPEN -> COUNTEREXAMPLE`** in the finite lattice-support class, at the certified **area-24** connected closed cubical RP² `S24` (edge- and vertex-manifold, all 48 links of degree 2) with exact all-fundamental amplitude `-1/8388608 = -2^-23`. This supersedes the area-30/32 witnesses as the smallest certified closed negative support and refutes the claim that closed manifold supports stay positive. The boundary-`B0` Möbius negativity is re-certified; the exact closed edge-manifold sign/magnitude law and the orientable closed edge-manifold positivity theorem are proved; global minimality below area 24, all-`beta` activity sign, and all actual 4D SU(2) Wilson targets remain `OPEN`.
- **Labels:** `COUNTEREXAMPLE` (closed-support positivity and all-area edge-manifold positivity, finite lattice-support class, area 24 RP²; with area-30, area-32, area-40 confirmations and area-18 boundary negatives); `PROVED` (closed edge-manifold sign/magnitude theorem, including the parity proof; orientable closed edge-manifold positivity; exact clean-room evaluations and topology certificates); `OPEN` (global minimum closed-negative area below 24; all-`beta`/mixed-spin support-activity sign; topological classification of the sign beyond the exact cycle-trace formula; general nonmanifold closed sign law; actual 4D SU(2) Wilson `(CF)_SN`, `(UCA*)`, `(CB0)/(CB1)`, `(UPT)`, seed `E`, mass gap, Clay).
- **Scope:** exact finite SU(2) fundamental-character lattice integrals on axis-aligned unit square-plaquette supports in `Z^4`, and the leading small-`beta` sign of connected support activities. No finite/lattice/model result is presented as an actual 4D SU(2) Wilson theorem. Negative fixed-support amplitudes refute unsigned positive-gas/coefficientwise-positivity heuristics; they do not refute absolute-value or weighted norm hypotheses such as weighted `(CF)_SN`.
- **Exact constants:** `S24`: `F=24`, `E=48`, `V=25`, `chi=1`, link degrees `{2:48}`, vertex-link cycles `c_v=1` at all 25 vertices, `C=sum_v c_v=25`, orientation conflicts `16`, same-direction links `M=20`, coordinate span lengths `[3,2,2,3]` (wrapping-free), amplitude `-1/8388608 = -2^-23 = -2^{C-E}`; 25 corner-graph cycles, 9 negative and 16 positive `+-2` traces. Area-30 witnesses: `F=30,E=60,V=31,chi=1,C=31`, amplitude `-1/536870912=-2^-29`. Area-32 pinch witnesses: `F=32,E=63,V=32,chi=1`, link degrees `{2:62,4:1}` (unique 4-valent link `(1,(1,0,0,0))`), amplitude `-1/2147483648=-2^-31`. Area-40 witness: `F=40,E=80,V=41,chi=1,C=41`, vertex-manifold, amplitude `-1/549755813888=-2^-39`. Boundary-`B0` Möbius representatives: `F=18,E=40,V=22,chi=0`, link degrees `{1:8,2:32}`, boundary 8 links equal to `B0`, activity with `B0` loop `-1/262144=-2^-18`. Positive controls: unit cube `+1/16`, `1x1x2` brick `+1/256`, `2x2x2` block boundary `+1/4194304`, two cubes meeting at one vertex (`C=16,E=24`) `+1/256`.
- **Files:** `REPORT.md` (this file), `su2eval.py` (clean-room exact evaluator), `checks.py` -> `checks.log` (`SUMMARY: PASS=49 FAIL=0`), `seed_replay_s24_suite.log` (`SUMMARY: PASS=58 FAIL=0`), `seed_replay_independent_suite.log` (`SUMMARY: PASS=42 FAIL=0`), `CLAIM.md`.
- **One-line public summary:** A 24-plaquette cubical RP² in `Z^4` has exact SU(2) fundamental spin-network amplitude `-2^-23`, refuting closed-support positivity and all-area edge-manifold positivity; the closed edge-manifold sign/magnitude law `Amp = 2^{-E} prod_cycles tr(prod T_e)` with `|Amp|=2^{C-E}`, orientability implying positivity, is proved and all leading negative witnesses are independently recertified.
- **Reproducibility:** `python3 checks.py` is pure Python 3 standard library, deterministic, reads only the named read-only certificate JSON/CSV inputs under the repository; prints `SUMMARY: PASS=49 FAIL=0`. Seed replays of the two prior verification suites are logged separately (`58/0`, `42/0`).

---

## 1. C10-L4 verdict card and conflict resolution

| Claim | Label | Evidence in this report | Scope |
|---|---|---|---|
| Closed-support positivity fails at area 24: `S24` closed cubical RP², `Amp=-2^-23` | `COUNTEREXAMPLE` (finite lattice) | §3.1, clean-room evaluator + topology; `-2^23` exact; seed replays 58/0 and 42/0 | connected closed square-plaquette support in `Z^4`; actual Wilson OPEN |
| Boundary-`B0` Möbius negativity: four reps, activity `-2^-18` | `PROVED` finite exact | §3.5, all four rows recomputed | open boundary-`B0` class; actual Wilson OPEN |
| Closed edge+vertex-manifold RP² negatives at area 30 (four supports) | `PROVED` finite exact | §3.2, all four recomputed `-2^-29` | finite lattice class |
| Closed nonmanifold pinch-link negatives at area 32 (two supports) | `PROVED` finite exact | §3.3, both recomputed `-2^-31` | one degree-4 link |
| Closed vertex-manifold nonorientable negative at area 40 | `PROVED` finite exact | §3.4, recomputed `-2^-39` | finite lattice class |
| Orientable closed edge-manifold supports (incl. vertex-manifold) have `Amp=+2^{C-E}>0` | `PROVED` | §2 theorem, controls and 250-support audit | finite lattice class |
| Closed edge-manifold sign/magnitude law: `Amp=2^{-E} prod_gamma tr(prod T_e)`, all cycle traces `+-2`, `#cycles=C`, `|Amp|=2^{C-E}` | `PROVED` | §2 complete proof (including parity lemma) | closed edge-manifold square-plaquette supports in `Z^4` |
| Global minimum closed-negative area; all-`beta` activity sign; topological sign classification beyond cycle trace; general nonmanifold closed sign law | `OPEN` | §4 | finite lattice frontier |
| Actual 4D SU(2) Wilson global positivity, weighted `(CF)_SN`, `(UCA*)`, `(CB0)/(CB1)`, `E`, mass gap | `OPEN` | §4 | actual Wilson unchanged |

**Reconciliation of stale records.** Earlier snapshots are superseded on three points:
1. "Closed-support positivity OPEN / area-32 hit provisional": the pair-gluing census, two independent recomputations, and the later area-30 and area-24 supports refute unrestricted closed-support positivity. The area-32 verdict is certified; the area-24 `S24` report is the stronger and earlier-stated minimal witness in the tested cube-chain family.
2. "Closed manifold subclass OPEN / minimal missing lemma = closed nonorientable edge-manifold square 2-cycle": `S24` **is** such a cycle (all links degree 2, all vertex links single cycles, nonorientable, `chi=1`), and its amplitude is negative. The orientable closed edge-manifold theorem is untouched because `S24` is nonorientable. The area-30 witnesses are also edge- and vertex-manifold nonorientable.
3. "Minimum closed-negative area 30 overall (32 in pair-XOR family)": superseded by `S24` at area 24; the area-40 witness further shows negative vertex-manifold supports outside the six-cube and pair-XOR families. Only the minimum *within* the stated finite families was ever proved; the global minimum remains `OPEN`.

---

## 2. Clean-room evaluator and the closed edge-manifold sign/magnitude theorem

### 2.1 Quaternion-moment evaluator (`su2eval.py`)

Parametrise the fundamental SU(2) matrix by a unit quaternion `x=(x0,x1,x2,x3)` on `S^3`:

```
U(x) = [[x0 + i x3,  x1 + i x2],
        [-x1 + i x2, x0 - i x3]]
```

Haar measure is the uniform probability measure on `S^3`. For even exponents

```
E[x0^{2a0} x1^{2a1} x2^{2a2} x3^{2a3}]
  = (prod_i (2a_i-1)!!) / (4 * 6 * ... * (4 + 2 sum_i a_i - 2)),
```

and any monomial with an odd exponent integrates to zero. Each matrix entry of `U` and of `U^{-1}` is linear in `x`; for a link `e` of degree `m` in a support (`m` faces contain the link) the exact link tensor

```
J_m(p_1,q_1,...,p_m,q_m) = int dU prod_{k=1}^m (U^{s_k})_{p_k q_k},   s_k in {+1,-1},
```

is computed by expanding the product of `m` linear forms, keeping even monomials, and applying the moment formula. Face traces identify the outgoing corner index of one link with the incoming corner index of the next link at each face corner; the full amplitude is the contraction of all link tensors over the `4F` corner variables.

For `m=2` the moment formula gives exactly

```
J_2(+,+)(p1,q1,p2,q2) = (1/2) eps(p1,p2) eps(q1,q2),
J_2(+,-)(p1,q1,p2,q2) = (1/2) delta(p1,q2) delta(q1,p2),
J_2(-,+) = J_2(+,-),     J_2(-,-) = J_2(+,+),
```

checked on all 16 index tuples. Thus every degree-2 link contributes one scalar `1/2` and two 2-variable tensor pairings (delta when the two face occurrences traverse the link in opposite directions, epsilon when they traverse it in the same direction). For a single degree-4 link (area-32 pinch witnesses) the 8-index tensor `J_4` is computed directly from the quaternion moments and contracted by explicit summation over its `2^8` external corner assignments while the remaining degree-2 graph contracts to paths and cycles. All arithmetic is exact `Fraction`; no seed evaluator is imported.

### 2.2 Closed edge-manifold sign/magnitude theorem

**Theorem.** Let `S` be a finite connected set of axis-aligned unit square plaquettes in `Z^4` such that every lattice link lies in exactly two plaquettes (`edge-manifold`). For a lattice vertex `v`, let `c_v` be the number of connected components of the local face-corner/link graph at `v` (equivalently the number of cycles in the graph whose nodes are faces incident to `v` and whose edges are incident links joining the two faces containing that link), and let `C(S)=sum_v c_v`. Build the 2-regular corner-constraint multigraph `G_S` as follows: each face corner is a node; each link contributes the two tensor pairings above between its two face-corner nodes, labelled `delta` (opposite traversal directions) or `epsilon` (same traversal direction), each with weight `1/2`. Then:

1. Every edge of `G_S` joins face corners at the same lattice vertex; `G_S = union_v G_v`; each `G_v` is 2-regular with exactly `c_v` cycles; hence `G_S` has exactly `C(S)` cycles `gamma`.
2. On every cycle `gamma`, the number `k_gamma` of `epsilon` pairings is **even**.
3. Orient each cycle `gamma` arbitrarily and write the ordered 2x2 factor matrices `T_e in {I, epsilon}` (replace `T_e` by its transpose when the traversal runs against the stored pairing orientation). Then

```
Amp_{1/2}(S) = 2^{-E} prod_gamma tr( prod_{e in gamma} T_e ),
```

each cycle trace is `+2` or `-2`, and therefore

```
|Amp_{1/2}(S)| = 2^{C(S)-E},     Amp_{1/2}(S) = s(S) 2^{C(S)-E},  s(S) in {+1,-1}.
```

4. If `S` is orientable, then `Amp_{1/2}(S) = +2^{C(S)-E} > 0`. In particular every orientable closed vertex-manifold edge-manifold support has `c_v=1`, `C=V`, and `Amp=+2^{V-E}>0`.

**Proof.**

*(1)* For a link with occurrences `(p_k,q_k)` (`p` at the start vertex of the traversal, `q` at the end vertex), the decompositions in §2.1 pair `p`-corners with `p`-corners and `q`-corners with `q`-corners for same-direction occurrences, and `p` with `q` across the two occurrences for opposite directions. Two occurrences traversing in the same direction start at the same endpoint and end at the same endpoint; opposite directions start at opposite endpoints and end at opposite endpoints. Hence every pairing joins corners at the same lattice vertex. At a vertex `v`, each node (face incident to `v`) has exactly two incident links at its corner, so `G_v` is 2-regular; its cycles are the components counted by `c_v`. Summing gives `C(S)` cycles.

*(2)* Fix `v` and one cycle `gamma` of `G_v`, with faces `f_1,...,f_m` and link edges `l_1,...,l_m` where `l_i` joins `f_i` and `f_{i+1}`. Model an incident lattice link at `v` by its oriented ray `(d, sigma_d)`, `sigma_d in {+1,-1}` (the link from `v` to `v+sigma_d e_d`). The local links and faces at `v` form a finite graph `H_v` whose vertices are the rays incident to `v` and whose edges are the faces containing `v`, joining the two rays of the face; the cycle `gamma` of `G_v` is a cycle in `H_v` visiting each of its rays once and each of its faces once.

For face `f_i` with ray signs `(sigma_a,sigma_b)` along its two axes `a != b`, the canonical plaquette orientation traverses the `a`-link in the direction `s_a = sigma_b` and the `b`-link in the direction `s_b = -sigma_a`, so the product of the two traversal signs at the corner is

```
p_i := s_a s_b = - sigma_a sigma_b.
```

Multiplying around the cycle, every ray sign occurs in exactly two face edges, hence

```
prod_i p_i = (-1)^m prod_i (sigma_a sigma_b) = (-1)^m.
```

Let the traversal sign of face `f_i` on its two incident cycle links be `u_i` on `l_{i-1}` and `w_i` on `l_i`, so `p_i = u_i w_i`. The link `l_i` is an epsilon pairing exactly when `w_i = u_{i+1}`, i.e. when `w_i u_{i+1} = +1`; let `r` be the number of `-1` products. Then `prod_i (w_i u_{i+1}) = prod_i (u_i w_i) = prod_i p_i = (-1)^m`, so `r = m mod 2`, and the number of epsilon pairings is `k_gamma = m - r = 0 mod 2`. They are even.

*(3)* Contracting a cycle with ordered factors `T_1,...,T_l` gives `tr(T_1 ... T_l)`. Since `T_e in {I, epsilon}` (or `epsilon^T = -epsilon` when traversed against the stored orientation) and `epsilon^2 = -I`, the product is `+- I` when `k_gamma` is even and `+- epsilon` when `k_gamma` is odd; the latter has trace zero, but (2) excludes it. Hence each cyclic trace is `+-2`; multiplying `2^{-E}` from all `E` link weights and `prod_gamma tr` gives the stated formula.

*(4)* If `S` is orientable, choose a face orientation assignment in which every shared link is traversed in opposite directions by its two incident faces. Reversing a face loop replaces `chi_{1/2}(U)` by `chi_{1/2}(U^{-1}) = chi_{1/2}(U)` (SU(2) fundamental characters are real), so the amplitude is unchanged. In this orientation every link pairing is a `delta` pairing, every `T_e = I`, and each of the `C(S)` cycles contributes `tr(I)=2`; hence `Amp = 2^{-E} 2^{C(S)} = +2^{C-E}`. QED.

**Remarks.** (i) The parity lemma (2) supplies the step left implicit in earlier magnitude-law arguments that checked it only on samples; `k_gamma` is even for every closed edge-manifold square-plaquette support, so zero cycle traces never occur. (ii) The sign `s(S)` is a nontrivial Z4/orientation invariant: `S24` has `M=20` even and `s=-1`, so no rule `s=(-1)^M` holds. (iii) The magnitude law uses `C=sum_v c_v`, not the number of vertices when vertices are pinched; e.g. the two-cube vertex pinch has `V=15`, `c_v=2` at the shared vertex, `C=16`, `E=24`, `Amp=+1/256=2^{C-E}`.

---

## 3. Certified supports

### 3.1 Area-24 cubical RP² `S24` (`COUNTEREXAMPLE`)

`S24` is the mod-2 boundary of six unit 3-cubes `(base x, missing coordinate m)`:

```
((-1,3,-2,-3),1) ((-1,3,-2,-2),1) ((0,3,-2,-3),1)
((0,3,-2,-3),2) ((0,3,-2,-2),0) ((0,3,-2,-2),2)
```

and equals the 24 plaquettes stored in `min_neg.json`. `checks.py` certifies with `analyze` and `evaluate_loops`:

- 24 distinct plaquettes; every one of the 48 links has degree exactly 2 (edge-manifold); zero mod-2 boundary;
- `V=25`, `E=48`, `F=24`, `chi=1`; face graph connected via all links and via degree-2 links alone;
- orientation propagation on the 48 links is inconsistent (16 conflicts), so the closed connected 2-manifold is nonorientable; with `chi=1` it is RP²;
- every vertex link graph is a single cycle (`c_v=1` at all 25 vertices, vertex-manifold), `C=25`, wrapping-free coordinate span lengths `[3,2,2,3]`;
- exact clean-room amplitude `-1/8388608 = -2^-23 = -2^{25-48}`; the 25 corner-graph cycles are all `+-2` (9 negative, 16 positive), giving sign `-1`;
- invariant under translation + face reversal, under reversing one face loop, and under repeated evaluation; deleting one face opens 4 boundary edges and gives amplitude 0; adding an isolated plaquette opens boundary and gives 0.

**Activity consequence.** For a connected spin patch with a common spin on all faces, the all-fundamental term of the closed-support activity is `-2^-23 rho_{1/2}(beta)^{24}` with `rho_{1/2}(beta)>0` for `beta>0`; every mixed-spin assignment has cost at least `25` (one face at spin 1). Since the finite-support character expansion is analytic at `beta=0`, `I_{S24}(beta) < 0` for all sufficiently small `beta>0`. This refutes closed-support positivity and the all-area edge-manifold positivity conjecture; it does not address the sign for all `beta`.

### 3.2 Area-30 edge+vertex-manifold RP² negatives (`PROVED` finite exact)

The four explicit supports obtained as an area-18 boundary-`B0` Möbius band plus a disjoint 12-face bumped disk below `x_2=0` are decoded from their stored plaquette data. Each is certified: `F=30,E=60,V=31,chi=1`, link degrees `{2:60}`, zero boundary, connected, nonorientable, vertex-manifold (`c_v=1`, `C=31`), exact amplitude `-1/536870912 = -2^-29 = -2^{31-60}`, with 31 nonzero cycle traces `+-2`.

### 3.3 Area-32 nonmanifold pinch-link negatives (`PROVED` finite exact)

The pair-gluing census of the 128 area-18 Möbius bands contains exactly two negative canonical closed supports. Each is certified: `F=32,E=63,V=32,chi=1`, zero boundary, connected through all shared links and through degree-2 links alone, link degrees `{2:62,4:1}` with a unique 4-valent pinch link at `(1,(1,0,0,0))`, nonorientable on the degree-2 links, coordinate span lengths `[3,3,3,2]` (wrapping-free), exact amplitude `-1/2147483648 = -2^-31 = -2^{V-E}` computed by the fresh evaluator including the explicit 4-point Haar link tensor. Deleting one face opens boundary and gives amplitude 0.

### 3.4 Area-40 vertex-manifold nonorientable negative (`PROVED` finite exact)

The ten-cube 3-chain recorded by the post-ledger vertex-manifold search gives a closed support with `F=40,E=80,V=41,chi=1`, all links degree 2, zero boundary, connected, nonorientable, vertex-manifold (`c_v=1`, `C=41`), exact amplitude `-1/549755813888 = -2^-39 = -2^{41-80}` with 41 nonzero `+-2` cycle traces. This shows negative closed edge+vertex-manifold supports also exist away from the six-cube and pair-XOR families.

### 3.5 Area-18 boundary-`B0` Möbius negatives (`PROVED` finite exact)

The four negative rows of the area-18 orbit table are decoded and certified: `F=18,E=40,V=22,chi=0`, link degrees `{1:8,2:32}`, the 8 degree-1 boundary links equal exactly the straight `B0` loop, connected, nonorientable on the 32 degree-2 links. The open support integral is 0 (unpaired boundary indices), while inserting the `B0` boundary loop gives exact activity `-1/262144 = -2^-18 = -2^{22-40}` for all four representatives. This re-certifies the boundary-class counterexample that seeded the closed-support question.

### 3.6 Positive controls, random audit and corruption

- Orientable closed edge-manifold controls: unit cube `+1/16` (`C=8,E=12`); `1x1x2` brick `+1/256` (`C=12,E=20`); `2x2x2` block boundary `+1/4194304` (`C=26,E=48`); two cubes meeting at one vertex `+1/256` (`V=15,E=24,C=16`, `c_v=2` at the pinch).
- A deterministic random cube-chain audit (seed `20261224`) tests 250 closed connected edge-manifold supports (40-60 faces): 0 mismatches of the cycle formula, cycle count equals `C`, all traces `+-2`, and absolute value equals `2^{C-E}`. All 250 sampled supports were orientable and positive, consistent with the orientability theorem and with the rarity of nonorientable boundaries in random cube clusters.
- The prior verification suites replay cleanly from read-only seeds: `SUMMARY: PASS=58 FAIL=0` (seed area-24 support suite, including the 1023-subset census with 16 negative boundaries, unique minimum area 24 `S24`, and the 250-support mixed-sign audit 249 positive / 1 negative) and `SUMMARY: PASS=42 FAIL=0` (independent check suite for `S24`, area-30, area-32 topology and amplitudes). Logs: `seed_replay_s24_suite.log`, `seed_replay_independent_suite.log`.

---

## 4. Remaining OPEN frontier and minimal missing lemmas

1. **Global minimal closed-negative area.** Area 24 is certified. Within the 10-cube 3-chain census area 24 is the unique minimum (16 negative boundaries with areas 24-42); no exhaustive all-support lower bound below 24 is proved. Minimal missing lemma: a complete enumeration/lower bound for closed square-plaquette supports of area `< 24` (or a smaller witness).
2. **All-`beta` / mixed-spin activity sign.** For `S24` and the other negative witnesses, the all-fundamental term is negative for every `beta>0`, and analyticity gives negative activity for all sufficiently small `beta>0`. Whether the full mixed-spin activity remains negative for all `beta>0`, or can change sign when higher-spin assignments compete, is `OPEN`.
3. **Sign classification beyond the cycle-trace formula.** The theorem gives an exact finite algorithm for the sign of any closed edge-manifold support (product of cycle traces / Z4 holonomy invariant). A closed-form topological classification of which surfaces have sign `-1`, and a general sign law for closed supports with links of degree `>=4` (pinch/seam links), remain `OPEN`.
4. **Actual 4D SU(2) Wilson.** No actual-Wilson spin-network global positivity, weighted `(CF)_SN`, `(UCA*)`, `(CB0)/(CB1)`, `(UPT)`, seed `E`, mass-gap, or Clay statement is proved or refuted here; all remain `OPEN`. Negative fixed-support amplitudes obstruct unsigned positive-coefficient/positive-gas routes but do not contradict weighted absolute-value norm bounds (weighted `(CF)_SN` uses norms of absolute coefficients/activities).

---

## 5. Labels

`COUNTEREXAMPLE` (closed-support positivity and all-area edge-manifold positivity, finite lattice-support class, certified area-24 RP² `S24`, amplitude `-2^-23`; with area-30 `-2^-29`, area-32 nonmanifold `-2^-31`, area-40 `-2^-39`, and area-18 boundary-`B0` `-2^-18` confirmations); `PROVED` (exact clean-room evaluations, topology certificates, closed edge-manifold sign/magnitude theorem including the parity proof, orientable closed edge-manifold positivity); `OPEN` (minimum closed-negative area, all-`beta` sign, topological sign classification, general nonmanifold closed sign law, and every actual 4D SU(2) Wilson target).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
