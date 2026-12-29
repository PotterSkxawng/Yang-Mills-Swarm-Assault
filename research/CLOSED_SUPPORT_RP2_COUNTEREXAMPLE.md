# Closed Lattice Spin-Network Supports: Area-4-18 Orbit Refinement and an Area-30 RP² Counterexample to Closed-Support Positivity

## Integrator card

- **One-line public summary:** A refined exact orbit/topology census through area 18 and an explicit closed cubical RP² support of 30 plaquettes in Z⁴ with exact all-fundamental amplitude `-1/536870912 = -2^{-29}` refute closed-support positivity, while closed Klein-bottle controls at areas 44-60 stay positive.
- **Claims and labels:**
  - `COUNTEREXAMPLE` (exact finite lattice spin-network algebra): explicit closed lattice-embeddable connected vertex-manifold RP² supports at area 30 (`V=31, E=60, F=30, chi=1`, boundary 0, every link degree 2, nonorientable) with exact all-fundamental amplitude `-1/536870912 = -2^{V-E}` verified by two independent exact evaluators; families at areas 38 (`-2^{-37}`) and 46 (`-2^{-45}`); 12 supports total (4 reflected area-18 Möbius bands × annulus length T=1,2,3). Leading spin activity `-(1/2^{29}) rho_{1/2}^{30}` is negative for all sufficiently small beta>0, so closed-support positivity / closed-support `I(A;beta)>=0` fails.
  - `PROVED` (exact finite computer-assisted tables): refined area-4-18 orbit topology/sign table over all 2,197 orbit representatives. Area amplitude sums: `1/8, 1/8, 21/32, 77/512, 89/64, 15007/4096, 41081/16384`; orbit counts `1,1,4,12,76,339,1764`; support counts `1,16,96,308,3424,16568,101616`; all connected. 576 edge-manifold reps = 572 positive + 4 negative; 573 vertex-manifold reps = 569 positive orientable (`+2^{V-E}`) + 4 negative nonorientable Möbius (`-2^{V-E}`); 3 vertex-pinched edge-manifold reps have `2·2^{V-E}`. All 2,197 reps have `amp = {+1,+2,+4,-1}·2^{V-E}`, with negative factor only on the four area-18 Möbius orbits. 433 area-16 seed orbit rows match the area≤16 rows of the area-18 table as multisets (0 differences).
  - `PROVED` (exact finite controls): closed nonorientable cubical Klein bottles at areas 44, 52, 60 (12 supports, `chi=0`, boundary 0, vertex-manifold) have positive amplitude `+2^{V-E}=2^{-44},2^{-52},2^{-60}`; sphere (cube) `+1/16`; orientable polycube torus (area 64) `+2^{-64}`; flat-disk caps of the four Möbius bands `+1/65536`.
  - `PROOF SKETCH WITH GAPS` / `OPEN`: general sign law `Amp(S)=(-1)^{chi(S)-b(S)} 2^{V-E}` for every connected degree-2 vertex-manifold all-fundamental cubical surface is verified on all 573 vertex-manifold reps (boundary `b=1`, `chi-b` even for orientable, odd for Möbius) and on sphere, torus, Klein bottle, RP²; a general all-area proof of the loop-sign count is the minimal missing lemma. All-spin/all-beta sign of closed activities beyond small beta and global closed partition function positivity are not decided.
- **Scope:** exact finite spin-network / strong-coupling lattice algebra on finite plaquette supports in Z⁴ (no torus wrapping). **No actual 4D SU(2) Wilson continuum, mass-gap, H2, O4c, or Wall-II theorem is claimed.** Results do not transfer to a continuum Gibbs measure.
- **Key constants:** RP² area 30: `V=31,E=60,F=30,chi=1`, `Amp=-2^{-29}=-1/536870912`; area 38: `V=39,E=76,F=38`, `Amp=-2^{-37}`; area 46: `V=47,E=92,F=46`, `Amp=-2^{-45}`. Klein bottle area 44: `V=44,E=88,F=44`, `Amp=+2^{-44}=+1/17592186044416`. Möbius band: `V=22,E=40,F=18`, `Amp=-2^{-18}=-1/262144`. Area-16 sum `15007/4096`; area-18 sum `41081/16384`.
- **Files:** `src/orbit_refine.py` → `tables/orbit_refined_18.csv`, `logs/orbit_refine.log`; `src/rp2_closed.py` → `logs/rp2_closed.log`, `tables/rp2_closed_{0..3}_{1..3}.csv`; `src/klein_lab.py` → `logs/klein_lab.log`; `src/verify_klein.py` → `logs/verify_klein.log`; `src/closed_surfaces.py` → `logs/closed_surfaces.log`; `src/checks.py` → `logs/checks.log` (18 PASS / 0 FAIL).
- **Opening exploited:** the seed area-18 Möbius-band audit (`-2^{V-E}` negative boundary supports, capped flat-disk closures positive, closed lattice negativity OPEN) plus the seed area-16/18 orbit and amplitude tables; cross-combined with the exact oriented-epsilon/Gram evaluator and a new reflected-band + annulus + disk gluing construction.
- **Ledger item moved:** C17-L4 - closed-support positivity moved from OPEN to refuted by `COUNTEREXAMPLE` at area 30; refined area-4-18 orbit tables and Möbius negative amplitudes certified; residual general all-area sign law isolated as the minimal missing lemma.

---

## 1. Construction of closed cubical RP² and Klein-bottle supports

All supports are finite sets of unit axis-aligned squares in Z⁴, represented by an integer base vertex `x` and two varying coordinate directions `a<b`. Boundaries are mod-2 sums of face edges. The seed area-18 Möbius bands are the four size-32 orbits with amplitude `-1/262144` in the area-18 all-fundamental orbit table; each representative has `F=18, V=22, E=40, chi=0`, boundary equal to the 8-edge square loop `B0` in the plane `x2=x3=0`, all links degree 2, and is nonorientable.

**Infinite-lattice coordinates.** All constructions below are in Z⁴ without periodic identification (no coordinate wraps; the annulus constructions use only `x0,x1∈[0,2]`, `x3∈[0,1]` and `x2∈[-1,3]`).

### 1.1 RP² family (area 30, 38, 46)

Fix any of the four Möbius-band orbit representatives `M` and let `R(M)` be its reflection `(x0,x1,x2,x3) -> (x0,x1,-x2,x3)`. The original band has `x2∈{0,1}` (interior on the + side of the boundary plane `x2=0`); `R(M)` has `x2∈{-1,0}` (interior on the − side).

For integer `T>=1`, let `C_T` be the open cubical cylinder of length `T` from `B0` at `x2=0` to `B0` shifted to `x2=+T`: for each layer `j=0,...,T-1` (base `x2=j`), take the 8 unit side squares of the 2×2 prism:
- varying `(x0,x2)` at `x1∈{0,2}`, `x0∈{0,1}` (4 squares per layer);
- varying `(x1,x2)` at `x0∈{0,2}`, `x1∈{0,1}` (4 squares per layer).

Let `D_T` be the flat 2×2 disk of 4 unit squares in the plane `x2=T` (varying `(x0,x1)`, `x0,x1∈{0,1}`, fixed `x3=0`). Define

\[
S_T \;=\; R(M)\;\cup\; C_T\;\cup\; D_T .
\]

`R(M)` and `C_T` meet only along `B0`; `C_T` and `D_T` meet only along the translated boundary square `B0'(T)`. All faces are distinct. The result is a closed connected cubical surface:
- **T=1:** `F=30, V=31, E=60, chi=31-60+30=1`; boundary 0; all 60 links degree 2; one component; orientability propagation fails; every vertex link is a single cycle. Closed connected nonorientable surface with `chi=1` is RP².
- **T=2:** `F=38, V=39, E=76, chi=1`, same manifold properties.
- **T=3:** `F=46, V=47, E=92, chi=1`, same manifold properties.

For each of the four seed bands and each `T=1,2,3` (12 supports), the exact all-fundamental amplitude (product of fundamental characters over faces, Haar integral over link variables, no boundary insertion) is:

| T | F | V | E | chi | exact amplitude | decimal exponent |
|---:|---:|---:|---:|---:|---:|---:|
| 1 | 30 | 31 | 60 | 1 | `-1/536870912` | `-2^{-29}` |
| 2 | 38 | 39 | 76 | 1 | `-1/137438953472` | `-2^{-37}` |
| 3 | 46 | 47 | 92 | 1 | `-1/35184372088832` | `-2^{-45}` |

In every case `amplitude = -2^{V-E} = -2^{-(E-V)}`. The exact values were computed twice with algorithmically independent exact-rational methods: oriented-epsilon rollback DSU and exact Gram-projector/Weingarten contraction; both agree on every support (`logs/rp2_closed.log`, `logs/checks.log`). Explicit face lists for all 12 supports are in `tables/rp2_closed_*.csv`.

### 1.2 Klein-bottle controls (area 44, 52, 60)

Replace the disk by a second reflected Möbius band translated to the other side. With `M` on `x2∈{0,1}` and `C_T^-` the annulus from `x2=0` down to `x2=-T`, set `M_2 = R(M) - (0,0,T,0)` (interior `x2∈{-T-1,-T}`, boundary at `-T`). Then `K_T = M ∪ C_T^- ∪ M_2` is a closed connected vertex-manifold surface with `chi=0`, nonorientable (Klein bottle) at `F=36+8T`, `V=F`, `E=2F`:
- T=1: `F=44,V=44,E=88`, amplitude `+2^{-44}=+1/17592186044416`;
- T=2: `F=52,V=52,E=104`, amplitude `+2^{-52}`;
- T=3: `F=60,V=60,E=120`, amplitude `+2^{-60}`.

All 12 Klein-bottle supports have all links degree 2, one component, nonorientable, and positive `+2^{V-E}` (`logs/klein_lab.log`; T=1 cross-checked by DSU and Gram in `logs/verify_klein.log`).

**Immediate consequence (COUNTEREXAMPLE).** The 12 RP² supports are closed, connected, lattice-embeddable, vertex-manifold cubical spin-network supports with NEGATIVE all-fundamental amplitude `-2^{V-E}`. In particular, the area-30 support has leading activity

\[
I_{S_1}(\beta) = A_S(1,\ldots,1)\prod_{f\in S}\rho_{1/2}(\beta) + O(\beta^{31})
= -\frac{1}{536870912}\,\rho_{1/2}(\beta)^{30} + O(\beta^{31}) < 0
\]

for all sufficiently small `β>0` (since `ρ_{1/2}(β)=(β/2)+O(β^3)>0` and every other spin assignment has total cost `>=31`). This refutes per-support closed-support positivity and any claim that every closed connected lattice-embeddable support has nonnegative all-fundamental amplitude or nonnegative activity near `β=0`. It also shows nonorientable closed supports are not uniformly positive: the Klein bottle has even Euler characteristic and gives `+2^{V-E}`, while RP² has odd Euler characteristic and gives `-2^{V-E}`.

---

## 2. Refined area-4-18 orbit topology/sign table

Starting from all 2,197 orbit representatives of the area-4-18 area-18 table (seed amplitude table), every representative was re-analysed combinatorially: `V,E,F,chi`, boundary edge count, link-degree profile, edge-manifoldness (all link face multiplicities ≤2), vertex-manifoldness (all vertex links single cycles), orientability, true face connectivity, and exact factor `amp·2^{E-V}`. The 433 area-16 orbit rows of the area-16 seed table were compared as multisets of `(area, orbit_size, amplitude)` with the area≤16 rows of the area-18 table: exact match, 0 differences.

| area | orbit reps | supports | exact amplitude sum | pos reps | neg reps |
|---:|---:|---:|---:|---:|---:|
| 4 | 1 | 1 | `1/8` | 1 | 0 |
| 8 | 1 | 16 | `1/8` | 1 | 0 |
| 10 | 4 | 96 | `21/32` | 4 | 0 |
| 12 | 12 | 308 | `77/512` | 12 | 0 |
| 14 | 76 | 3,424 | `89/64` | 76 | 0 |
| 16 | 339 | 16,568 | `15007/4096` | 339 | 0 |
| 18 | 1,764 | 101,616 | `41081/16384` | 1,760 | 4 |
| **total** | **2,197** | **122,029** | - | **2,193** | **4** |

All 2,197 reps are connected. The four negative reps are exactly the area-18 Möbius orbits (`orbit_size=32`, amplitude `-1/262144`).

**Topology/sign refinement.**

- Edge-manifold reps: **576** = 569 positive orientable vertex-manifold + 4 negative nonorientable vertex-manifold (Möbius) + 3 positive orientable vertex-pinched (`amp = 2·2^{V-E}`; `bad_vertex_links≠0`).
- Vertex-manifold reps: **573** = 569 positive orientable with `amp = +2^{V-E}` + 4 negative nonorientable with `amp = -2^{V-E}`. Boundary component count `b=1` for all 573 (mod-2 boundary `B0` is one 8-edge cycle), and the exact sign satisfies `amp = (-1)^{chi-b} 2^{V-E}` on all 573.
- Factor `amp·2^{E-V}` over all 2,197 reps: `+1`: 636; `+2`: 1,418; `+4`: 139; `-1`: 4. Thus every area≤18 orbit rep has amplitude of the form `s·2^{p}·2^{V-E}` with `s∈{+1,-1}`, `p∈{0,1,2}`, and `s=-1` occurs only for the four vertex-manifold nonorientable boundary Möbius bands.

**Observed general sign law (PROOF SKETCH WITH GAPS).** Combining (i) the 573 vertex-manifold open reps with `b=1`, (ii) the cube sphere (`chi=2,b=0`, `+1/16`), (iii) the polycube torus (`chi=0,b=0`, `+2^{-64}`), (iv) the Klein bottles (`chi=0,b=0`, `+2^{-44},+2^{-52},+2^{-60}`), and (v) the RP² family (`chi=1,b=0`, `-2^{-29},-2^{-37},-2^{-45}`), every tested connected degree-2 vertex-manifold all-fundamental cubical surface satisfies

\[
\mathrm{Amp}(S) = (-1)^{\chi(S)-b(S)}\,2^{V-E},
\]

equivalently `(-1)^k` times `2^{V-E}` where `k` is the nonorientable genus (`k=0` orientable). For closed surfaces `b=0`, the sign is `(-1)^{chi}`, so closed nonorientable surfaces of odd crosscap number (RP² etc.) are negative and those of even crosscap number (Klein bottle, etc.) are positive. The missing lemma for a general all-area proof is an exact count of the signs and lengths of the epsilon-contraction loops in the oriented-epsilon evaluation for arbitrary vertex links; no counterexample to this law was found. Non-degree-2 supports also have positive amplitudes in the area≤18 census (factors +1,+2,+4), but no general formula is claimed there.

---

## 3. Controls and scope

- **Flat-disk capping (seed check):** symmetric-difference capping of each of the four area-18 Möbius bands by the flat 2×2 disk gives an 18-face closed support with exact amplitude `+1/65536`; two of the four are vertex-manifold spheres (`V=20,E=36,F=18,chi=2`). These are positive, but they are not the only closed completions: the reflected-band + annulus + disk completion gives the negative RP² support at area 30.
- **Pair-XOR partial check:** 60 of 176 distinct pair-XOR orbit classes of the 128 Möbius supports were evaluated before a cutoff; all were positive (amplitudes from `1/256` down to `1/3145728`, orientability propagation true). This partial census is not used for the verdict.
- **Scope guard:** every statement is exact finite spin-network / strong-coupling lattice algebra. No actual 4D SU(2) Wilson continuum theorem, mass gap, H2, O4c, Wall-II, or Clay problem consequence is claimed. The area-30 RP² is a valid closed cubical support in Z⁴, not a torus-wrapped toy; it directly refutes per-support closed all-fundamental positivity and small-β closed activity positivity in the finite spin-network class.

---

## 4. Reproduction

Pure Python 3 stdlib; exact `fractions.Fraction`; seed tables/evaluator read-only (credited to the seed area-18 certification and exact evaluator lineage). All commands run from the campaign root:

- `python3 src/orbit_refine.py` → `logs/orbit_refine.log`, `tables/orbit_refined_18.csv` (all 2,197 reps; 0 mismatches).
- `python3 src/rp2_closed.py` → `logs/rp2_closed.log`, `tables/rp2_closed_{0..3}_{1..3}.csv` (12 RP² supports, DSU=Gram, assertions pass).
- `python3 src/klein_lab.py` → `logs/klein_lab.log` (12 Klein bottles, positive `+2^{V-E}`).
- `python3 src/verify_klein.py` → `logs/verify_klein.log` (DSU=Gram for T=1 Klein bottle; torus controls).
- `python3 src/closed_surfaces.py` → `logs/closed_surfaces.log` (cube, torus, slab, flat-cap controls).
- `python3 src/checks.py` → `logs/checks.log` (**18 PASS / 0 FAIL**).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
