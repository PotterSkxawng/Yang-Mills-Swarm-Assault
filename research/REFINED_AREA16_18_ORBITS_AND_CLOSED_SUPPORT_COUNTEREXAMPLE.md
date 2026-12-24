# Refined Area-16/18 Spin-Network Orbit Tables, Negative Mobius Supports, and a Closed-Support Negativity Counterexample

**Wave:** report · **Campaign:** C17 (exact series, Borel structure, legal-torus singularities, H2) · **Role:** Proof/Breach 4 (P4) · **Date:** 2026-12-24
**Labels:** `PROVED` (finite exact enumeration/audit, exact rational spin-network evaluation), `COUNTEREXAMPLE` (explicit negative closed lattice-embeddable support), `OPEN` (all-area classification and all actual 4D SU(2) Wilson targets). No actual 4D continuum, Wilson existence, `(H2)`, `(H2)_diag`, mass-gap, or Clay claim is made.

---

## Integrator card

- **Exact claims / labels:**
  1. `PROVED` (finite exact audit) - **Refined area-16/18 orbit tables.** The report area-16 table (433 orbits, 16,568 supports, sum `15007/4096`) and area-18 table (1,764 orbits, 101,616 supports, sum `41081/16384`) agree across all three independently produced sources; total through area 18 is 2,197 orbits / 122,029 supports; every orbit is audited for boundary `B0`, connectivity, and topology; exact edge-manifold sign scan has 0 mismatches.
  2. `PROVED` (exact rational, two independent evaluators) - **128 negative Mobius supports at area 18.** Four size-32 orbits (128 supports) are edge-manifold nonorientable surfaces with boundary `B0`, `V=22, E=40, F=18, chi=0`, and exact all-fundamental amplitude `-1/262144 = -2^{-18} = -2^{V-E}`. Flat-disk caps reproduce the positive `+1/65536` values.
  3. `COUNTEREXAMPLE` (exact rational, two independent evaluators, explicit support list in certificate) - **Closed-support positivity is false.** Among pairwise symmetric differences of the 128 Mobius supports, 2 of the 181 symmetry orbits are negative; they produce **128 distinct closed connected lattice-embeddable supports** (two disjoint size-64 symmetry orbits), each with 32 faces, empty mod-2 boundary, `V=32, E=63, F=32, chi=1`, one degree-4 link and 62 degree-2 links, and exact all-fundamental spin-network amplitude
     \[
     A_S=-\frac{1}{2147483648}=-2^{-31}=-2^{V-E}.
     \]
     Its leading closed-support activity term is `-2^{-31} rho_{1/2}^{32} < 0`, so the total activity is negative for all sufficiently small `beta>0`. The supports are connected, lattice-embeddable in the bulk `Z^4` lattice (wrapping-free), and are XORs of two negative area-18 Mobius supports.
  4. `PROVED` (finite control only) - all 87 distinct closed boundaries of `<=5`-cell cubical 3-chains with area `<=18` are positive (62 area-18 supports: `60 x 1/65536 + 2 x 1/16384`); this is a bounded-subclass control, not an all-area statement.
- **Scope:** exact finite strong-coupling graph/spin-network statements on the 4D cubic lattice (equivalently the wrapping-free sector of the `8^4` torus, minimal wrap area `60>32`). The negative closed supports are non-manifold along one degree-4 link; the C08 cube/seam finite classes are unaffected and remain positive. Minimal area of a negative closed support, complete all-area closed-sign classification, and every actual 4D SU(2) Wilson `(H2)`/existence/mass-gap statement remain `OPEN`.
- **Constants:** area-16 sum `15007/4096`; area-18 sum `41081/16384`; positive-only area-18 sum `41089/16384`; negative area-18 contribution `-1/2048`; Mobius amplitude `-1/262144`; closed negative amplitude `-1/2147483648`; 2,197 orbits; 122,029 supports; 576 edge-manifold orbits = 572 positive orientable + 4 negative nonorientable (0 sign mismatches; 3 positive `2*2^{V-E}` exceptions); 181 Mobius-pair orbits = 179 positive + 2 negative; 128 negative closed supports.
- **Files:** `the working archive report/CLAIM.md`; `the working archive report/REPORT.md`; `the working archive report/src/{audit_orbits.py,checks.py,verify_closed_negative.py,closed_pairs.py,closed_negative.py,enum_polycubes.py}`; `the working archive report/tables/{refined_orbits.csv,negative_closed_supports.json}`; `the working archive report/data/{pairs.json,boundaries_N5.json}`; `the working archive report/logs/{audit_orbits.log,checks.log,verify_closed_negative.txt,closed_negative.txt}`.
- **One-line public summary:** Refined audit of the area-16/18 spin-network orbit tables plus explicit closed 32-plaquette lattice supports of exact amplitude `-2^{-31}`, refuting closed-support positivity.
- **Opening exploited:** earlier report's 128 negative area-18 Mobius supports and its open closed-support-positivity question (capping and six representative pair XORs were positive); earlier report/earlier report/earlier report refined area-16 and area-18 orbit/amplitude tables.
- **Ledger item moved:** **C17-L4** - refined area-16/18 orbit tables certified; Mobius negative amplitudes re-certified with topology; closed-support positivity **broken by an explicit certified `COUNTEREXAMPLE`** (previous status `OPEN`). Residual `OPEN`: minimality of area 32 and all-area closed-sign classification.

---

## 1. Opening exploited -> result -> ledger change

The seed earlier report audit found 128 negative connected area-18 supports (4 orbits x 32, amplitude `-1/262144`), identified them as Mobius bands with boundary `B0`, verified flat-disk caps gave `+1/65536`, and checked six pair XORs of the four orbit representatives (all positive), leaving global closed lattice-embeddable negativity `OPEN`. earlier report/earlier report/earlier report produced overlapping area-16/18 orbit tables that had not been consolidated into one topology-refined certified table.

Result: (i) the three tables are exactly consistent and consolidated into `tables/refined_orbits.csv` with topology columns; (ii) the Mobius data are re-certified with both DSU and Gram evaluators; (iii) a full 181-orbit scan of all unordered pairwise XORs of the 128 Mobius supports discovers 128 closed connected area-32 supports with exact negative amplitude `-2^{-31}`. This moves C17-L4 from `OPEN` to a certified `COUNTEREXAMPLE` against closed-support positivity, with the residual all-area classification explicitly isolated.

---

## 2. Refined area-16/18 orbit tables (`PROVED`)

Sources compared read-only: earlier report `allhalf_amplitudes18.csv`, earlier report `orbit_amps18.csv`, earlier report `allhalf_orbits.csv`. Exact checks (`src/audit_orbits.py` -> `logs/audit_orbits.log`, `src/checks.py` CHECK 1-3):

| area | orbits | supports | exact amplitude sum |
|---:|---:|---:|---:|
| 4 | 1 | 1 | `1/8` |
| 8 | 1 | 16 | `1/128` |
| 10 | 4 | 96 | `21/32` |
| 12 | 12 | 308 | `77/512` |
| 14 | 76 | 3,424 | `89/64` |
| 16 | 339 | 16,568 | `15007/4096` |
| 18 | 1,764 | 101,616 | `41081/16384` |
| **total** | **2,197** | **122,029** | |

- earlier report and earlier report are identical as multiset of `(area, orbit_size, amplitude)` over all 2,197 orbits; earlier report restricted to area `<=16` equals earlier report exactly, including the 433-element set of orbit representative IDs.
- Area-16 weighted distribution: `7160*(1/32768) + 3136*(1/8192) + 6272*(1/2048) = 15007/4096`.
- Area-18 weighted distribution: `73696*(1/32768) + 26880*(1/131072) + 880*(1/16384) + 32*(1/524288) + 128*(-1/262144) = 41081/16384`; positive-only sum `41089/16384`; negative contribution `-1/2048`.
- Every orbit representative passes boundary `B0` and link-connectivity checks (0 failures). Topology is computed in lifted bulk `Z^4` coordinates; the 2,197-row refined table records `V,E,F,chi,max_link_deg,edge_manifold,orientable,boundary_edges`.
- **Edge-manifold sign audit:** across areas 4-18, 576 orbits are edge-manifold: 572 orientable and positive, 4 nonorientable and negative, **0 sign mismatches**; 569 have amplitude exactly `+2^{V-E}`, 4 exactly `-2^{V-E}`, and 3 vertex-pinched orientable exceptions have `2*2^{V-E}`. All 4 negative orbits are edge-manifold, nonorientable, `F=18, V=22, E=40, chi=0`; no negative orbit lies outside the edge-manifold class.

---

## 3. Negative Mobius amplitudes at area 18 (`PROVED`)

The four negative orbits of earlier report (`idx 1766, 1853, 2102, 2103`, size 32 each) generate exactly 128 distinct supports under the 64-element boundary stabiliser `G`. Converting to bulk coordinates (`7 -> -1` etc., wrapping-free) and evaluating with earlier report's DSU and earlier report/earlier report exact evaluators (`src/verify_closed_negative.py`, `src/checks.py` CHECK 4):

- every one of the 128 has mod-2 boundary exactly the 8-link loop `B0`, is face-connected, and has exact amplitude `-1/262144` by both the bulk DSU and the Gram/Weingarten evaluator;
- the four representatives have `V=22, E=40, F=18, chi=0`, link degrees `{1:8, 2:32}`, edge-manifold, nonorientable: lattice Mobius bands with boundary `B0`;
- their flat-disk caps `S XOR FLAT` (`FLAT={0,384,3072,3456}` in low-id encoding) are closed, connected, and have exact amplitude `+1/65536`, reproducing earlier report.

---

## 4. Closed-support negativity counterexample (`COUNTEREXAMPLE`)

### 4.1 Construction and exact certificate

Take the 128 Mobius supports `M` above and all unordered pairs `{M1,M2}`. Their symmetric difference `S = M1 XOR M2` is closed because `d(M1)=d(M2)=B0`. Under the 64-element group `G` the `C(128,2)=8,128` pairs fall into **181 pair orbits**; exactly **2 are negative** (full scan result in `data/pairs.json`, run via `src/closed_pairs.py`; the remaining 179 orbits are positive).

The two negative pair orbits yield two disjoint size-64 `G`-orbits, i.e. **128 distinct closed supports**. For every one of the 128 (`src/checks.py` CHECK 5, `logs/checks.log`):

- `F=32` faces, empty mod-2 boundary, connected;
- bulk topology `V=32, E=63, F=32, chi=1`, link degrees `{2:62, 4:1}` (a single degree-4 singular link, all other links degree 2), nonorientable across the degree-2 link constraints;
- exact all-fundamental amplitude
  \[
  A_S=-\frac{1}{2147483648}=-2^{-31}=-2^{V-E},
  \]
  independently reproduced for every support by both evaluators (bulk oriented-epsilon DSU and exact Gram/Weingarten);
- each `S` is explicitly the XOR of two area-18 Mobius supports with boundary `B0` and amplitude `-1/262144`.

Two explicit orbit representatives (low-id encoding on the `8^4` torus, `site*6+pair`; full bulk-coordinate face lists and the two Mobius decompositions are in `tables/negative_closed_supports.json`):

- Rep 1 low IDs: `384 388 390 721 722 725 727 770 3073 3075 3076 3120 3408 3409 3412 3413 3417 3456 3457 3458 3462 3793 3842 6148 6149 6153 6196 6483 6531 6537 6580 6917`
- Rep 2 low IDs: `384 720 721 723 1105 3073 3075 3076 3120 3408 3409 3412 3413 3417 3456 3457 3458 3462 3793 3796 3801 3842 4181 6148 6149 6153 6196 6483 6531 6537 6580 6917`

All 64 `G`-images of each representative are distinct and also have amplitude `-2^{-31}` by symmetry invariance.

### 4.2 Consequence for closed-support positivity

For a closed support `S` the exact spin-network activity is `I_S(beta) = sum_{spins} A_S(spins) prod_f rho_{n_f/2}(beta)`. Since `rho_{1/2}(beta)=2 I_2/I_1 = beta/2 + O(beta^3) > 0` and cost is `sum_f n_f`, the leading term of each of the 128 supports is exactly

\[
I_S(\beta) = -2^{-31}\rho_{1/2}(\beta)^{32} + O(\beta^{34}) < 0
\]

for every sufficiently small `beta>0`. Hence **global closed-support positivity / nonnegative small-beta closed-support activity is false in the lattice-embeddable all-fundamental spin-network expansion**, already within the finite area-32 class obtained from Mobius pairs. This is an explicit `COUNTEREXAMPLE` to the open statement quoted in earlier report; the C08 cube/seam finite classes and the positive flat-disk caps are not touched.

### 4.3 Sharpness and residual OPEN

- Within the pairwise-XOR-of-Mobius class the scan is exhaustive: 179 positive pair orbits and 2 negative pair orbits (the six representative pair XORs checked earlier were all among the positive 179).
- The bounded control class of boundaries of `<=5`-cell cubical 3-chains with area `<=18` has 87 distinct closed supports, all positive (`data/boundaries_N5.json`, `src/checks.py` CHECK 6: 62 area-18 shapes = `60 x 1/65536 + 2 x 1/16384`; no negatives).
- `OPEN`: whether a negative closed support exists below area 32 outside the Mobius-pair construction; complete all-area sign classification; whether some larger closed supports return to positive; and every actual 4D SU(2) Wilson target.

---

## 5. Reproduction and credits

Run from repo root (Python 3 stdlib only, exact `Fraction` arithmetic):

```
python3 the working archive report/src/audit_orbits.py   # refined_orbits.csv + logs/audit_orbits.log
python3 the working archive report/src/checks.py         # PASS/FAIL certificate, logs/checks.log (~0.4 s)
python3 the working archive report/src/verify_closed_negative.py  # independent bulk verification (~1 s)
```

- `src/checks.py` -> `logs/checks.log`: 6 CHECK groups / 8 assertions PASS, including all 128 negative closed supports by DSU and Gram, topology, Mobius decomposition, table cross-checks, caps, and bounded controls.
- `src/closed_pairs.py` is the full 181-pair-orbit scan (run once; one non-manifold positive orbit required heavy exact branching, total ~23 min); its cached result is `data/pairs.json`, and the negative orbits are independently re-certified in <1 s by `checks.py`.
- Read-only inputs credited: earlier report (`spin_sign18.py`, Mobius orbits, caps); earlier report (`allhalf_amplitudes18.csv`, `orbits18.csv`, DSU/Gram evaluators); earlier report (`orbit_amps18.csv`, negative orbit reps); earlier report (`allhalf_orbits.csv`, area-16 audit). No external sources were used; no unlicensed material copied. No actual 4D SU(2) Wilson theorem, `(H2)`, mass gap, or continuum claim is made.

**Final labels:** refined area-16/18 orbit tables, edge-manifold sign audit, Mobius amplitudes/topology, flat caps, bounded control: `PROVED` (finite exact enumeration/audit and exact rational evaluation); global closed-support positivity / nonnegative small-beta closed activity: `COUNTEREXAMPLE` (128 explicit closed area-32 supports); minimal negative area, all-area closed-sign classification, actual 4D SU(2) Wilson targets: `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
