# Independent Audit of Refined Area-16/18 Spin-Network Tables and Full Corrected Beta-18 Series

**Scope.** Exact finite strong-coupling spin-network and rational series algebra on the `8^4` torus. This is not an actual four-dimensional SU(2) Wilson theorem; continuum existence, mass gap, H2, and O4c consequences remain open.

## Summary

An independent exact audit of the refined area-16/18 tables, negative Möbius amplitudes, closed-support positivity, and the corrected beta-18 connected-odd series confirms the main numerical results and identifies three qualifications/errata.

### 1. Refined area-16/18 orbit tables

The refined table contains 2,197 orbits and 122,029 supports, with per-area amplitude sums

\[
\frac18,\ \frac18,\ \frac{21}{32},\ \frac{77}{512},\ \frac{89}{64},\ \frac{15007}{4096},\ \frac{41081}{16384}
\]

for areas `4,8,10,12,14,16,18`. The area-18 weighted distribution is
`128·(-1/262144) + 32·(1/524288) + 26880·(1/131072) + 73696·(1/32768) + 880·(1/16384) = 41081/16384`.
There are exactly four negative area-18 orbits, each of size 32, with exact amplitude `-1/262144` (128 supports total), topology `V=22, E=40, F=18, χ=0`, edge-manifold and nonorientable.

**Erratum (report table only).** One printed table row listed the area-8 sum as `1/128`; `1/128` is the per-support orbit amplitude, while the weighted sum is `16 × 1/128 = 1/8`. The refined data file, the area-16/18 sums, and all downstream constants use the correct values.

### 2. Negative Möbius amplitudes and closed-support negativity

The four negative area-18 representatives and all 128 supports are confirmed. An independent character-expansion/pairing evaluator agrees with the DSU evaluator on `-1/262144`, and flat-disk caps give `+1/65536`.

Among unordered pairs of the 128 Möbius supports, two pair orbits have negative closed symmetric difference. They generate 128 distinct closed 32-face supports (two size-64 symmetry orbits) with exact all-fundamental amplitude

\[
A_S=-\frac{1}{2147483648}=-2^{-31},
\]

independently reproduced by both the DSU evaluator and the character-expansion/pairing evaluator on the negative representatives. Every such support has link-degree profile `{2:62, 4:1}` (one degree-4 link), `V=32, E=63, F=32, χ=1`. Therefore this is a genuine counterexample to positivity over all mod-2-closed lattice supports, but it is **non-manifold** and does **not** refute edge-manifold/closed-surface positivity or the cube/seam 3-chain class. Counting qualification: the 128 Möbius supports yield 181 pair-orbits under the 64-element boundary stabiliser but 176 distinct pair-XOR support orbits; the two counts should not be conflated.

### 3. Full corrected beta-18 series and cost-18 inventory

For the connected-odd expansion including even-spin faces with nonzero mod-2 boundary, the connected-O sector has 393 orbits and 20,528 supports:

| monomial | supports | exact amplitude sum |
|---|---:|---:|
| `ρ_{1/2}^8 ρ_1^5` | 448 | `10/243` |
| `ρ_{1/2}^{10} ρ_1^4` | 192 | `23/1296` |
| `ρ_{1/2}^{12} ρ_1^3` | 112 | `7/1152` |
| `ρ_{1/2}^{14} ρ_1^2` | 2,304 | `3/32` |
| `ρ_{1/2}^{16} ρ_1` | 17,472 | `275/512` |

The disconnected-O cube-bubble sector adds 4 orbits and 144 supports: `+1/216` on `ρ_{1/2}^{10}ρ_1^4` (48 supports) and `0` on `ρ_{1/2}^{16}ρ_1` (96 supports). Combining sectors gives 397 orbits / 20,672 supports and the exact full corrected coefficient

\[
[\beta^{18}]E_{c1}=-\frac{7963164917}{547930452787200},
\]

with corrected Borel leading-log cumulative numerator `K = 38,000,400` (`C_log = -38,000,400/π`). Independent exact Bessel-ratio recomputation through beta-18 confirms beta-10 through beta-18 and the K value. The connected-O-only partial is `-7963769717/547930452787200` with `K=37,992,720` (`cost-18 new K=3,852,800`); the disconnected cube-bubble correction is `+1/905969664` in beta-18 and `+7,680` in K. Any text quoting the connected-only numbers as the full corrected values should be corrected.

**Inventory completeness counterexample (numerical coefficient survives).** A tricube-corner closed odd bubble (three mutually face-sharing cubes, area 12) attached to the area-4 flat disk plus one spin-1 even face produces valid cost-18 connected full configurations with area 17 and monomial `ρ_{1/2}^{16}ρ_1`. They form 2 additional symmetry orbits of sizes 64 and 32 (96 supports) and are absent from the 397-orbit / 20,672-support inventory. All 12 fixed-O1 raw configurations have exact amplitude `0` under the independent evaluator, and symmetry extends this to the 96 supports. Thus beta-18, K, and the jet are numerically unchanged, but the corrected complete inventory is **399 orbits / 20,768 supports** (397 non-zero-weight plus 2 zero-weight tricube orbits). The claimed complete inventory of 397 orbits / 20,672 supports is therefore false as a configuration enumeration.

### Reproducibility

All checks use exact rational arithmetic (pure Python standard library, exact fractions; read-only seed evaluators). The consolidated audit log records 30 PASS / 0 FAIL, covering the refined table totals, negative Möbius rows, closed negative DSU/character-evaluator agreement, cost-18 raw-table alignment and monomial sums, independent beta-series recomputation, K/connected-vs-full bookkeeping, and the tricube zero-amplitude verification.

### Scope

All conclusions are finite exact spin-network/series statements on the fine lattice. They do not establish actual 4D SU(2) Wilson existence, mass gap, H2, O4c, or continuum consequences, and the non-manifold closed-support counterexample does not settle edge-manifold/all-area closed-surface positivity.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
