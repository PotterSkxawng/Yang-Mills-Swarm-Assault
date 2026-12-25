# Closed-Support Negativity at Area 24: Edge-Manifold Nonorientable Closed Spin-Network Supports and Refined Area-16/18 Orbit Ledger

**Date:** 2026-12-24
**Labels:** `PROVED` (finite exact enumeration/audit and exact rational spin-network evaluation), `COUNTEREXAMPLE` (explicit negative closed lattice-embeddable supports at area 24), `OPEN` (lower bound below area 24 outside the certified family, all-area sign classification, and all actual 4D SU(2) Wilson statements). No actual 4D continuum, Wilson existence, `(H2)`, or mass-gap theorem is claimed.

---

## Integrator card

- **Exact claims / labels:**
  1. `PROVED` (finite exact audit) - **Refined area-16/18 orbit ledger.** The area-16 table is 433 orbits / 16,568 supports with exact all-fundamental sum `15007/4096`; the area-18 table is 1,764 orbits / 101,616 supports with sum `41081/16384`; total through area 18 is 2,197 orbits / 122,029 supports. Four area-18 orbits (32 supports each; 128 total) are edge-manifold nonorientable Mobius bands with the 8-link boundary `B0`, `V=22,E=40,F=18,chi=0`, and amplitude `-1/262144 = -2^{-18} = -2^{V-E}`. Across areas 4-18, 576 edge-manifold orbits split 572 positive orientable + 4 negative nonorientable (0 sign mismatches).
  2. `COUNTEREXAMPLE` + `PROVED` (exact rational, three evaluations) - **128 negative closed connected edge-manifold nonorientable lattice supports at area 24.** Two 64-element symmetry orbits (64 supports each) of closed connected supports with empty mod-2 boundary, `F=24`, `V=25`, `E=48`, `chi=1`, link-degree profile `{2:48}` (every link degree 2: edge-manifold, no singular link), orientability constraints inconsistent (nonorientable), and exact all-fundamental spin-network amplitude
     \[
     A_S=-\frac{1}{8388608}=-2^{-23}=-2^{V-E}.
     \]
     The value is certified by three exact rational evaluators: bulk oriented-epsilon DSU, torus oriented-epsilon DSU, and exact Gram/Weingarten. Each support is an explicit symmetric difference `C = M XOR S` of one certified negative area-18 Mobius support `M` (`A_M=-1/262144`, boundary `B0`) and one certified area-10 boundary-`B0` filling `S` (positive amplitude). Its leading closed-support activity is `-2^{-23} rho_{1/2}^{24} + O(beta^{26}) < 0` for all sufficiently small `beta>0`.
  3. `PROVED` (complete finite family scan) - **Area `<=24` capped-family classification.** For `C = M XOR S` with `M` any of the 128 certified Mobius supports and `S` any certified boundary-`B0` filling of area `<=14` (94 filling orbits under the 64-element boundary stabiliser), there are 7,478 distinct closed-support symmetry orbits through area 32. Complete evaluation of all 1,593 orbits with `F<=24` gives exactly 2 negative orbits (both area 24, as above) and 1,591 positive orbits; no negative closed support occurs below area 24 in this family. Across the full 7,478-orbit family, all 73 orbits whose degree-2 orientability constraints are inconsistent were evaluated and all are negative (area 24: 2, 26: 6, 28: 54, 30: 11).
- **Scope:** exact finite strong-coupling graph/spin-network statements on the 4D cubic lattice (bulk `Z^4` lift of the `8^4` torus; wrapping-free since area `<=32 < 64`). The negative closed supports are edge-manifold (not merely non-manifold exceptions). The C08 cube/seam finite classes are not touched. Lower bound below area 24 outside the certified family, complete all-area closed-sign classification, and every actual 4D SU(2) Wilson `(H2)`/existence/mass-gap statement remain `OPEN`.
- **Constants:** area-16 sum `15007/4096`; area-18 sum `41081/16384`; Mobius amplitude `-1/262144`; new closed area-24 amplitude `-1/8388608 = -2^{-23}`; 2 area-24 symmetry orbits x 64 = 128 new negative closed supports; capped-family counts 7,478 orbits (area 10:5, 12:9, 14:3, 16:40, 18:98, 20:451, 22:322, 24:665, 26:1,215, 28:3,199, 30:1,394, 32:77); area `<=24` subfamily 1,593 orbits = 1,591 positive + 2 negative; nonorientable family members 73 = 2+6+54+11; 576 edge-manifold area-18-class orbits = 572 positive orientable + 4 negative nonorientable.
- **Files:** `REPORT.md`; `src/caps_scan.py`; `src/eval_subset.py`; `src/topo_scan.py`; `src/certify.py`; `src/bench_eval.py`; `data/caps_candidates.json`; `data/caps_topo.json`; `data/eval_until24.jsonl`; `data/eval_results.jsonl`; `tables/negative_closed_area24.json`; `logs/caps_count.log`; `logs/topo_scan.log`; `logs/eval_until24.log`; `logs/eval_nonorientable.log`; `logs/neg24_cert.log`.
- **One-line public summary:** Refined audit of the area-16/18 spin-network orbit tables plus 128 explicit closed connected edge-manifold nonorientable area-24 lattice supports of exact amplitude `-2^{-23}`, lowering the certified negative closed-support area from 32 to 24.
- **Opening exploited:** prior finite closed-support results left open whether negative closed supports exist below area 32 or outside Mobius-pair symmetric differences; the area-18 certified Mobius bands had only been capped by the flat disk or paired with another Mobius band. Combining the complete certified boundary-`B0` filling list through area 14 with all 128 Mobius supports closes the area-`<=24` capped-family classification and produces an area-24 edge-manifold counterexample.
- **Ledger item moved:** C17-L4 - refined area-16/18 orbit tables re-certified; Mobius negative amplitudes re-certified; closed-support positivity remains false with a strengthened, lower-area, edge-manifold `COUNTEREXAMPLE` at area 24 (previous certified negative closed area was 32 and non-manifold). Residual `OPEN`: minimal negative closed area below 24 outside the capped family, all-area closed-sign classification, actual-Wilson scope.

---

## 1. Opening exploited -> result -> ledger change

Earlier work certified the area-16/18 orbit-and-amplitude tables and found 128 negative connected area-18 supports (four size-32 orbits, the lattice Mobius bands with boundary `B0` and amplitude `-1/262144`). Capping those Mobius bands by the flat 4-plaquette disk gave positive `+1/65536` closed supports; six representative pairwise XORs were positive; a later exhaustive pairwise-XOR scan of the four Mobius orbits found two negative symmetry orbits at area 32 (`-2^{-31}`), each non-manifold with one degree-4 link and 62 degree-2 links. That left open: (a) whether negative closed supports exist below area 32 or outside the Mobius-pair class; (b) whether an edge-manifold closed negative support exists.

Result: instead of capping a Mobius band only by the flat disk or another Mobius band, cap each of the 128 Mobius supports by every certified boundary-`B0` filling of area `<=14` (the complete earlier report support list has 3,845 fillings in 94 symmetry orbits through area 14). This is a rigorous finite family because every symmetric difference `M XOR S` is closed (`dM = dS = B0`). The resulting 7,478 closed-support symmetry orbits contain 73 nonorientable members; all 73 are negative, including two area-24 orbits with an edge-manifold topology (all link degrees 2). A complete evaluation of the 1,593 orbits through area 24 shows these are the only negatives below 25 in the family. This moves the C17-L4 ledger item by lowering the certified negative closed-support area from 32 to 24 and by exhibiting closed negativity in the edge-manifold class.

---

## 2. Refined area-16/18 orbit tables (`PROVED`)

Sources compared read-only: the area-16 orbit table (433 rows) and the area-18 orbit table (2,197 rows). Exact checks (`src/certify.py`):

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

- Area-16 weighted distribution: `7160*(1/32768) + 3136*(1/8192) + 6272*(1/2048) = 15007/4096`.
- Area-18 weighted distribution: `73696*(1/32768) + 26880*(1/131072) + 880*(1/16384) + 32*(1/524288) + 128*(-1/262144) = 41081/16384`; positive-only sum `41089/16384`; negative contribution `-1/2048`.
- Area-18 negative class: 4 orbit representatives, each size 32 (128 supports), `F=18`, `V=22`, `E=40`, `chi=0`, link degrees `{1:8 (boundary), 2:32}`, edge-manifold nonorientable, boundary `B0`, amplitude `-1/262144`.
- Edge-manifold sign scan through area 18: 576 edge-manifold orbits = 572 orientable positive (including the three vertex-pinched orientable exceptions with `2*2^{V-E}`) + 4 nonorientable negative; 0 sign mismatches.

---

## 3. New negative closed edge-manifold supports at area 24 (`COUNTEREXAMPLE` / `PROVED`)

### 3.1 Construction and certificate

Let `M` range over the 128 certified negative area-18 Mobius supports and `S` over the certified boundary-`B0` supports of area `<=14` (`data/caps_candidates.json`; the complete area-`<=14` portion of the certified 122,029-support support list). For every pair, `C = M XOR S` has empty mod-2 boundary. Because the 64-element boundary stabiliser acts diagonally on pairs, fixing one orbit representative for `S` (94 representatives through area 14) and ranging `M` over all 128 Mobius supports covers every symmetry orbit of `C`; canonicalising `C` under the 64-element group gives 7,478 distinct closed-support orbits (`logs/caps_count.log`). Exact DSU evaluation of all 1,593 orbits with `F<=24` (`data/eval_until24.jsonl`) finds exactly two negative orbits, both at area 24.

Two explicit orbit representatives (low-id encoding `site*6 + pair` on the `8^4` torus, lifted to bulk `Z^4` coordinates; full JSON certificate `tables/negative_closed_area24.json`):

- **Rep 1:** `1 2 3 4 6 48 385 388 390 426 428 430 770 812 3076 3117 3118 3119 3166 3459 3460 3501 3550 3887`
- **Rep 2:** `1 2 3 6 48 339 340 341 345 386 387 388 432 720 721 724 729 769 1105 1109 3075 3076 3459 3795`

For both representatives (`src/certify.py` -> `logs/neg24_cert.log`):

- `F=24` faces, empty mod-2 boundary, one face-connected component;
- `V=25`, `E=48`, `chi = V-E+F = 1`, link-degree profile `{2:48}`: every link has degree 2 (edge-manifold; no boundary links and no singular links);
- orientation constraints across shared links are inconsistent: nonorientable;
- exact all-fundamental amplitude
  \[
  A_C=-\frac{1}{8388608}=-2^{-23}=-2^{V-E},
  \]
  independently reproduced by bulk oriented-epsilon DSU, torus oriented-epsilon DSU, and exact Gram/Weingarten evaluation;
- each `C` is explicitly `M XOR S` with a certified Mobius support `M` (`A_M=-1/262144`, boundary `B0`) and a certified area-10 boundary-`B0` filling `S` (`S` lists in the JSON certificate): for Rep 1, `S = 2 4 6 388 390 770 3072 3076 3456 3460`; for Rep 2, `S = 1 3 48 387 432 769 3072 3075 3456 3459`;
- each representative has a 64-element image orbit under the boundary stabiliser; the two orbits are disjoint, giving **128 distinct negative connected closed supports at area 24**.

### 3.2 Consequence for closed-support positivity and activity

For a closed support `C`, the exact spin-network activity expands as `I_C(beta) = sum_{spins} A_C(spins) prod_f rho_{n_f/2}(beta)` with `rho_{1/2}(beta) = beta/2 + O(beta^3) > 0`. Each of the 128 new supports therefore has leading activity

\[
I_C(\beta)=-2^{-23}\rho_{1/2}(\beta)^{24}+O(\beta^{26})<0
\]

for all sufficiently small `beta>0`. This is a new explicit `COUNTEREXAMPLE` to closed-support positivity/nonnegative small-beta closed activity, now at area 24 and in the edge-manifold class. It strictly improves the previous certified negative closed area 32 (which was non-manifold, link-degree profile `{2:62, 4:1}`); the C08 cube/seam finite classes remain positive.

### 3.3 Complete area-`<=24` family sign table and nonorientable classification

For the capped family `C = M XOR S` (`M` a certified Mobius support, `S` a certified boundary-`B0` filling of area `<=14`), exact DSU evaluation of all 1,593 orbits of area `<=24` (`src/eval_subset.py --mode until --until 24` -> `logs/eval_until24.log`, `data/eval_until24.jsonl`) gives:

| area `F` | G-orbits | exact amplitude distribution |
|---:|---:|---|
| 10 | 5 | `5 x 1/256` |
| 12 | 9 | `4 x 1/1024 + 5 x 1/256` |
| 14 | 3 | `3 x 1/4096` |
| 16 | 40 | `18 x 1/16384 + 19 x 1/4096 + 3 x 1/2048` |
| 18 | 98 | `92 x 1/65536 + 6 x 1/16384` |
| 20 | 451 | `85 x 1/262144 + 358 x 1/65536 + 8 x 1/32768` |
| 22 | 322 | `192 x 1/1048576 + 78 x 1/262144 + 1 x 1/131072 + 50 x 1/65536 + 1 x 1/32768` |
| 24 | 665 | `2 x (-1/8388608) + 2 x 1/16777216 + 232 x 1/4194304 + 401 x 1/1048576 + 24 x 1/524288 + 4 x 1/262144` |
| **total** | **1,593** | **1,591 positive + 2 negative** |

Thus within the certified capped family there is no negative closed support below area 24, and the negative closed support at area 24 is unique up to symmetry (two orbits / 128 supports). Topological pre-scan of all 7,478 family orbits (`src/topo_scan.py` -> `logs/topo_scan.log`) found 73 orbits with inconsistent degree-2 orientation constraints (`orientable_deg2 = False`), distributed by area `{24: 2, 26: 6, 28: 54, 30: 11}`; exact evaluation of all 73 (`logs/eval_nonorientable.log`, `data/eval_results.jsonl`) shows every one is negative:

- area 24: 2 orbits, amplitude `-1/8388608`;
- area 26: 6 orbits, amplitude `-1/33554432`;
- area 28: 54 orbits, amplitude `-1/134217728` (50 with `{2:56}`, 4 with `{2:54,4:1}`);
- area 30: 11 orbits, amplitudes `-1/536870912` (5 orbits, `{2:60}`) and `-1/134217728` (6 orbits, with one or two degree-4 links).

All amplitudes satisfy a signed topological formula `A = -2^{V-E}` on these nonorientable supports (or its higher-valence analogue). Orientability gives positive amplitudes on the evaluated orientable members through area 24.

---

## 4. Residual OPEN and minimal missing lemma

1. **Area lower bound outside the capped family:** all closed supports of area `<24` are not enumerated here; our positive result `1,591/1,593` and the `2` negatives at area 24 are complete only for `C = M XOR S` with `M` a Mobius support and `S` a certified boundary-`B0` filling of area `<=14`. The minimal missing lemma is: *every connected closed lattice 2-cycle of area `<24` has nonnegative all-fundamental amplitude*, and more strongly classification of all closed area-24 supports (not only the capped family).
2. **All-area closed-sign classification:** whether negative closed supports exist at every larger even area, whether edge-manifold closed supports can be positive or negative solely by orientability, and the general signed amplitude formula `A = +/- 2^{V-E}` for higher-valence links remain `OPEN`.
3. **Actual 4D SU(2) Wilson:** nothing here proves or refutes actual 4D SU(2) Wilson existence, `(H2)`, mass gap, `BL`, mass-gap routeI, or any continuum statement; all such targets remain `OPEN`.

---

## 5. Reproduction and credits

Run from the repository root (Python 3 standard library only; exact `Fraction` arithmetic; all writes inside this slot):

```
python3 src/caps_scan.py --amax 14 --count-only          # 7,478 orbits, data/caps_candidates.json
python3 src/topo_scan.py                                 # topology/orientability scan, data/caps_topo.json
python3 src/eval_subset.py --mode until --until 24 --out data/eval_until24.jsonl
python3 src/eval_subset.py --mode nonorientable --out data/eval_results.jsonl
python3 src/certify.py                                   # tables/negative_closed_area24.json, logs/neg24_cert.log
```

`src/certify.py` runs in <1 s and reproduces all headline assertions. Read-only inputs credited: earlier report area-18 support list (`data18.txt`); earlier report/earlier report exact evaluators and area-18 orbit/amplitude tables; earlier report area-16 orbit table; earlier report Mobius negative-support audit; earlier report negative closed area-32 support certificate and refined orbit ledger. No external sources were used; no unlicensed material copied. No actual 4D SU(2) Wilson theorem, `(H2)`, mass gap, or continuum claim is made.

**Final labels:** refined area-16/18 orbit tables, edge-manifold sign audit, Mobius amplitudes: `PROVED` (finite exact audit/evaluation); closed-support positivity/nonnegative small-beta closed activity: `COUNTEREXAMPLE` (128 explicit closed connected edge-manifold nonorientable area-24 supports, amplitude `-2^{-23}`, plus prior area-32 examples); complete area-`<=24` capped-family sign classification: `PROVED`; minimal negative closed area below 24 outside the family, all-area closed-sign classification, actual 4D SU(2) Wilson targets: `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
