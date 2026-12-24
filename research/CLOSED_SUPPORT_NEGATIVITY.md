# Exhaustive pair-gluing census of closed lattice-embeddable spin-network supports: two exact negative amplitudes at area 32

## Integrator card

- **Exact claims and labels.**
  1. `PROVED` (exact finite enumeration) + `COUNTEREXAMPLE` (closed-support positivity, finite lattice-support class): the 128 area-18 lattice-embeddable nonorientable boundary-`B0` Möbius-band supports (four orbits of size 32 under the 64-element stabilizer `G` of `B0` in `Z^4`) have pair symmetric differences `S Δ T` that reduce under `G` to exactly **176 canonical closed supports** (all 176 have zero mod-2 boundary, connected face graph through shared links). Of these, **174 are exact-evaluated**; exactly **2** have negative all-fundamental amplitude
     `Amp(1/2,...,1/2) = -1/2147483648 = -2^{-31} = -2^{V-E}`,
     and the other **172** are positive. Two area-36 supports of high branching complexity (`1,594,323` and `43,046,721`) are left unevaluated.
     Both negative supports have `F = 32` faces, `V = 32` vertices, `E = 63` links, `chi = V - E + F = 1`, link-degree profile `{2: 62, 4: 1}` (one 4-valent pinch link, all other links 2-valent), are nonmanifold and nonorientable (inconsistent orientation constraints on the 62 degree-2 links), and have coordinate span `<= 3` in every direction (wrapping-free on an `L = 8` torus). Each is exactly the symmetric difference of two of the 128 negative area-18 Möbius bands with `|S ∩ T| = 2` shared faces (`18 + 18 - 2·2 = 32`). Both exact amplitudes are reproduced by **three independent exact evaluators**: oriented-epsilon rollback DSU, Gram/Weingarten projector contraction, and quaternion `S^3` moment integration. Hence closed-support positivity is false in this finite lattice-support class: the leading activity term is `-2^{-31} rho_{1/2}(beta)^{32} < 0` for every `beta > 0`, the next spin cost is at least 33, and analyticity at `beta = 0` gives negative small-`beta` activity.
  2. `PROVED` (exact finite census): among the 174 evaluated canonical closed pair-XOR supports the amplitude distribution is
     `{1/256:1, 1/1024:1, 1/16384:4, 1/32768:1, 1/65536:8, 1/262144:2, 1/1048576:9, 1/3145728:1, 1/4194304:8, 1/16777216:19, 1/67108864:10, 1/134217728:3, 1/268435456:20, 1/805306368:4, 1/1073741824:36, 1/2147483648:2, -1/2147483648:2, 1/4294967296:42, 7/2415919104:1}`;
     areas range over `{12,16,18,20,22,24,26,28,30,32,34,36}`, and both negative supports occur at area 32. All 36 edge-manifold canonical closed pair-XOR supports have link degrees all 2, are orientable, and are positive. All evaluated supports of area `< 32` are positive; the minimum closed-negative area in this pair-XOR family is 32, while the minimum over all closed lattice supports remains `OPEN`.
  3. **Scope guard.** These are finite square-plaquette spin-network supports in `Z^4` (mod-2 closed 2-cycles). The negative supports carry one nonmanifold degree-4 pinch link; closed **manifold** (edge-manifold/vertex-manifold) positivity is not refuted (the 36 edge-manifold pair-XORs are all orientable/positive), and remains `OPEN`. No actual 4D SU(2) Wilson theorem, `(CF)_SN`, `(UCA*)`, `(CB0)/(CB1)`, seed `E`, or mass-gap statement is claimed; those remain `OPEN`.
- **Constants:** `-2^{-31} = -1/2147483648`; inherited boundary amplitude `-2^{-18} = -1/262144`; inherited flat-disk cap `+2^{-16} = +1/65536`; `V=32`, `E=63`, `F=32`, `chi=1`; link degrees `{2:62,4:1}`; 128 negative area-18 Möbius supports `= 4 x 32`; 176 canonical closed pair-XOR supports; 174 evaluated (172 positive, 2 negative); 2 skipped (`complexity 1594323` and `43046721`); 36 edge-manifold all orientable/positive.
- **Files:** `CLAIM.md`, `REPORT.md`; `search_closed.py` -> `search_closed.log` (initial probe); `enumerate_pairs.py` -> `enumerate_pairs.log`, `closed_pair_supports.json`; `eval_closed_pairs.py` -> `eval_closed_pairs.log`, `closed_pair_amps.json`; `verify_closed_support.py` -> `verify_closed_support.log` (`SUMMARY: PASS=51 FAIL=0`); `crosscheck_qmoment.py` -> `crosscheck_qmoment.log` (`QMOMENT_CROSSCHECK PASS`); `eval_skipped_qmoment.py` (optional two-support evaluator). All pure Python 3 stdlib, deterministic; read-only inputs: the area-18 orbit table and exact evaluator from the prior census archive.
- **One-line public summary:** Exhaustive gluing of the 128 negative area-18 Möbius-band spin-network supports yields 176 canonical closed lattice supports, exactly two of which have exact amplitude `-2^{-31}` at area 32, refuting closed-support positivity for nonmanifold lattice 2-cycles while all 36 edge-manifold closed pair-XORs remain positive.
- **Opening exploited:** the prior area-18 orbit/amplitude audit established four negative Möbius-band orbits (128 supports, boundary `B0`, amplitude `-2^{-18}`) and checked only caps with one flat disk and six representative pair symmetric differences (all closed positive), leaving closed lattice-embeddable negativity `OPEN`. Exploiting the full 64-element `G`-orbit structure of all 128 supports exposes all relative `G`-placements of pairs; exact-enumerating every canonical pair symmetric difference decides the pair-gluing closed-support question.
- **Ledger item moved:** Campaign C10 ledger item **C10-L4** (spin-network sign/global positivity; Möbius negative amplitudes and closed-support positivity) moves closed-support positivity from `OPEN` to `COUNTEREXAMPLE` in the finite lattice-support class (certified area-32 closed nonmanifold supports, amplitude `-2^{-31}`), with a complete exact 176-support pair-XOR census. **C10-L1** receives the certified lattice counterexample to unrestricted positive coefficient/activity assumptions, while weighted/absolute-value `(CF)_SN` remains unaffected and `OPEN`; actual-Wilson scope is unchanged.

---

## 1. Census construction and exact reduction

### 1.1 Inputs and symmetry group

The prior census supplies four area-18 orbit representatives (indices `1766, 1853, 2102, 2103`) of connected lattice-embeddable boundary-`B0` supports, each with nonorientable Möbius-band topology (`V=22, E=40, F=18, chi=0`, link degrees `{1:8, 2:32}`) and exact fundamental amplitude `-1/262144`. Closing each representative under the 64-element stabilizer `G = D4(plane square) x signed permutations(transverse)` of the straight `2 x 2` boundary loop `B0` gives four orbits of size 32 and `128` distinct supports. Every support in these orbits has the same 8-edge mod-2 boundary `B0`.

### 1.2 Pair symmetric differences and canonical reduction

For any two supports `S, T` with `∂S = ∂T = B0` (mod 2), `S Δ T` has empty mod-2 boundary. Because `G` acts on all supports and preserves amplitude, the set of pair symmetric differences up to `G` is obtained by fixing a representative `S` in each of the four orbits and letting `T` range over all 128 supports, then canonicalizing under the 64 group elements. This produces exactly **176 canonical closed supports**. Direct recomputation confirms for all 176: mod-2 boundary edges `0`, distinct plaquettes, and face graph connected through shared links. Their area distribution is

`{12:2, 16:3, 18:3, 20:7, 22:6, 24:7, 26:14, 28:17, 30:13, 32:52, 34:26, 36:26}` (total 176).

Each canonical support is recorded with its plaquette ids, `V,E,F,chi`, link-degree profile, manifold flag, orientation diagnostic, face-component count, and DSU matching-branch complexity in `closed_pair_supports.json`; exact amplitudes and status are in `closed_pair_amps.json`.

### 1.3 Exact evaluation

The oriented-epsilon rollback DSU evaluator computes exact `Fraction` amplitudes of the all-fundamental product of plaquette traces. Supports are ordered by branching complexity `prod_links (m_l - 1)!!` over links of multiplicity `m_l > 2` (degree-2 links contribute no branch). **174 of 176** canonical supports are evaluated exactly: 172 have positive amplitude and exactly 2 have negative amplitude `-1/2147483648`. Two area-36 supports with complexity `1,594,323` and `43,046,721` are recorded as unevaluated (`amp = null` in `closed_pair_amps.json`); they are not used in any claim. Among the evaluated supports all of area `< 32` are positive; both negative supports have area 32.

---

## 2. The two certified negative closed supports

### 2.1 Plaquette certificates

Using the bulk plaquette-id code `pid = 8 * (sum_d (x_d+20) * 64^d) + pair_index` with coordinate offset `20` and plane pairs `[(0,1),(0,2),(0,3),(1,2),(1,3),(2,3)]`, the two canonical negative supports are:

```
# N1 (32 plaquettes)
40478881 40478882 40478885 40478889 40478890 40478901 40511648 40511652
40511658 40511660 40512160 40512164 40512169 40512170 40512171 40512181
40512674 40512685 40544938 40544940 42576033 42576040 42576043 42576051
42576553 42608800 42608809 42608811 42608819 42609312 42609323 42641576

# N2 (32 plaquettes)
40478881 40478882 40478885 40478889 40478890 40478901 40511648 40511652
40511658 40511660 40512161 40512165 40512169 40512170 40512181 40544930
40544938 42576033 42576040 42576043 42576051 42576553 42608800 42608809
42608811 42608819 42609312 42609315 42609323 42609825 42641576 42642080
```

### 2.2 Topology and exact amplitude certification

For both supports, `verify_closed_support.py` recomputes and checks:

- **Closed:** 0 mod-2 boundary edges (every link occurs an even number of times); removing one plaquette opens 4 boundary edges (corruption control). Oriented signed edge counts have both `+2` and `-2` multiplicities because the support is nonorientable; closure here is the standard mod-2 closure used in the lattice spin-network expansion.
- **Geometry:** `V = 32`, `E = 63`, `F = 32`, `chi = 1`; link-degree histogram `{2: 62, 4: 1}`; coordinate span `[3,3,3,2]`, so embedded wrapping-free in a bulk `Z^4` (and in an `L = 8` torus); face graph connected through shared links.
- **Nonmanifold/nonorientable:** one 4-valent pinch link, all other links 2-valent; orientation propagation across the 62 degree-2 links is inconsistent on each support.
- **Three independent exact evaluations** all equal `-1/2147483648`:
  1. oriented-epsilon rollback DSU (`fund_integral_dsu`);
  2. Gram/Weingarten projector contraction (`fund_integral_gram`);
  3. quaternion `S^3` moment integration (`eval_network`), with no epsilon or Gram projector; runtime ~10-12 s per support.
- **Identity:** `-1/2147483648 = -2^{V-E} = -2^{-31}`.
- **Provenance:** each support is an explicit symmetric difference `S Δ T` of two of the 128 negative area-18 boundary-`B0` supports with `|S ∩ T| = 2` faces (so `|S Δ T| = 18 + 18 - 4 = 32`); and both `S` and `T` have 8-edge mod-2 boundary `B0`, confirming closure of the pair.

### 2.3 Consequence for closed-support positivity

For a support `S` of `F` faces, the spin-network/character expansion activity has leading all-fundamental term `Amp_S(1/2,...,1/2) rho_{1/2}(beta)^F`, with `rho_{1/2}(beta) > 0` for `beta > 0`. For each negative support, `F = 32`, leading coefficient `-2^{-31} < 0`, and every other spin assignment has cost at least `33` (assigning spin `1` to one face raises cost by 1). Since the finite-support expansion is analytic at `beta = 0`, the activity `I_S(beta)` is strictly negative for all sufficiently small `beta > 0`; the leading monomial is negative for every `beta > 0`. Therefore **closed-support positivity fails for connected lattice-embeddable closed supports** (mod-2 closed 2-cycles), deciding the question left `OPEN` by the prior seed. The negative supports are nonmanifold (one degree-4 link); all 36 edge-manifold closed pair-XOR supports in the census are orientable and positive, so closed manifold positivity remains `OPEN`.

---

## 3. Exact census distribution

From `eval_closed_pairs.log` / `closed_pair_amps.json` (174 evaluated canonical supports):

| amplitude | count |
|---|---:|
| `-1/2147483648` | 2 |
| `1/4294967296` | 42 |
| `1/1073741824` | 36 |
| `1/268435456` | 20 |
| `1/16777216` | 19 |
| `1/67108864` | 10 |
| `1/1048576` | 9 |
| `1/4194304` | 8 |
| `1/65536` | 8 |
| `1/16384` | 4 |
| `1/805306368` | 4 |
| `1/134217728` | 3 |
| `1/256` | 1 |
| `1/1024` | 1 |
| `1/32768` | 1 |
| `1/262144` | 2 |
| `1/2147483648` | 2 |
| `1/3145728` | 1 |
| `7/2415919104` | 1 |

The non-power-of-two rational amplitudes (`1/805306368`, `1/3145728`, `7/2415919104`) occur on nonmanifold supports with multiple degree-4 links; they are exact Weingarten sums. All 36 edge-manifold supports (all link degrees 2) are orientable and positive. Two high-complexity area-36 supports are unevaluated; see `closed_pair_supports.json` for their ids and link profiles (`{2:40,4:16}` with complexity `43046721`; `{2:46,4:13}` with complexity `1594323`).

---

## 4. Checks and reproduction

All scripts are pure Python 3 standard library, deterministic, and read only the archived area-18 orbit table plus the read-only exact evaluator module. From the slot directory:

```
python3 enumerate_pairs.py            # writes closed_pair_supports.json
python3 eval_closed_pairs.py --cap 200000   # writes closed_pair_amps.json
python3 verify_closed_support.py > verify_closed_support.log   # SUMMARY: PASS=51 FAIL=0
python3 crosscheck_qmoment.py > crosscheck_qmoment.log   # QMOMENT_CROSSCHECK PASS
```

`verify_closed_support.py` checks: 4 negative orbits of size 32, 128 distinct area-18 supports, boundary `B0` for all, inherited flat-disk caps `+1/65536`, 176 canonical closed pair-XORs, 174 evaluated / 2 skipped with stated complexities, zero mod-2 boundary for all, exactly 2 negative and 172 positive, 36 edge-manifold all orientable/positive, both negative supports' topology/counts/embedding span/connectivity, DSU = Gram = `-1/2147483648 = -2^{V-E}`, corruption boundary test, and explicit provenance as `S Δ T` with `|S∩T| = 2`. `crosscheck_qmoment.py` reproduces both negative amplitudes with the independent quaternion `S^3` moment evaluator. No failures (`PASS=51 FAIL=0`; `QMOMENT_CROSSCHECK PASS`).

**Final labels.** Pair-gluing census (176 canonical closed supports, 174 exact amplitudes, distribution, 2 skipped), topology/embedding/provenance certificates, and 3-evaluator confirmation: `PROVED` exact finite arithmetic/computation. Negative closed lattice-embeddable amplitudes (`-2^{-31}`) and failure of small-`beta` positive activity: `COUNTEREXAMPLE` to closed-support positivity in the finite lattice-support class. Closed manifold (edge-manifold/vertex-manifold) positivity and minimal closed-negative area: `OPEN`. Actual 4D SU(2) Wilson `(CF)_SN`, `(UCA*)`, `(CB0)/(CB1)`, `(UPT)`, seed `E`, mass gap, and Clay: `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
