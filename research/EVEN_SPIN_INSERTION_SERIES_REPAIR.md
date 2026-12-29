# Even-spin insertions in the strong-coupling coarse Wilson activity: exact minimal counterexample and corrected coefficients

## Integrator card

- **Exact claims and labels.**
  1. `COUNTEREXAMPLE` (finite exact algebra, computer-assisted enumeration): the boundary-support formula for the one-step blockspin coarse activity `E_c1(beta)` of the 4D SU(2) lattice gauge theory omits valid connected spin networks in which an even-spin face `Q` has nonzero mod-2 boundary. The minimal instance has total activity cost 10: an area-8 odd-spin support `O` carrying eight spin-1/2 faces together with one spin-1 face `Q` whose four boundary links lie in the link set of `O`. There are exactly 16 such pairs on the 8^4 torus; each has exact spin-network amplitude `1/128`, so the summed contribution is `(1/8) rho_{1/2}^8 rho_1` and `+1/16384` at order `beta^10`.
  2. `PROVED` (exact rational series arithmetic): including the nine even-spin insertion monomials through total cost 16 gives the corrected connected-universe coefficients `beta^10 = 1153/2211840`, `beta^12 = -185797/849346560`, `beta^14 = 1692667/11890851840`, `beta^16 = 51396613/11415217766400`, and the cost-at-most-16 part of `beta^18 = -3455397773/136982613196800`. The old boundary-support value `beta^16 = -3427667/11415217766400` has the wrong sign.
  3. `PROVED` (exact rational Borel algebra): the leading `t=2` Borel logarithm numerator `K` for cost at most 16 changes from `8,372,560` to `10,477,264`; every term and every partial sum keeps the same positive sign, so no finite-order cancellation occurs.
  4. `OPEN` (scope and completeness): the displayed `beta^18` value contains only cost-at-most-16 monomial contributions; it is not the full `beta^18` coefficient. Disconnected closed odd components of area at least 8 remain a residual caveat for `beta^14` and `beta^16`, and cost-18 and cost-20 insertions remain unenumerated.
- **Scope.** All statements are exact finite strong-coupling graph and spin-network identities for the lattice SU(2) character expansion. They are not statements about the actual finite-coupling 4D SU(2) Wilson Gibbs measure; existence, mass gap, and continuum limits remain outside this result.
- **Constants.** Corrected coefficients as listed above; missing Borel numerator `2,104,704`; old `K = 8,372,560`; corrected `K = 10,477,264`.
- **Files.** This report. Independent exact checks are logged by `verify_series.py` (26 PASS, 0 FAIL) and the lattice incidence audit (16 minimal pairs, PASS); the two exact spin-network evaluators agree on amplitude `1/128` for all 16 configurations.
- **One-line public summary.** A valid connected spin network with one even-spin face and nonzero boundary is omitted by the boundary-support strong-coupling expansion; it first appears at order `beta^10`, changes the sign of `beta^16`, and raises the leading Borel logarithm numerator by `2,104,704`.
- **Opening exploited.** The late earlier working reports contradiction in the strong-coupling series cluster between the older boundary-support expansion and the even-spin insertion networks found in the area-16 support census.
- **Ledger item moved.** Counterexample and obstruction sweep, constant and scope audit item C21-L3 (kill/retain register): the old-universe `beta^10` through `beta^16` and cost-at-most-16 Borel constants are killed as full connected `E_c1` values and retained only for the restricted boundary-support class; the corrected connected-universe values are retained.

## 1. Setting and the boundary-support restriction

Write the one-step blockspin coarse activity as

`E_c1(beta) = sum_{connected S: boundary(S)=B0} sum_{n_f >= 1} A_S({n_f}) prod_f rho_{n_f/2}(beta)`,

where `rho_{n/2}(beta) = (n+1) I_{n+1}(beta) / I_1(beta)` and `n_f = 2 j_f` labels the spin of face `f`. In this expansion the supports `S` are unions of faces whose full mod-2 boundary equals the straight `b=2` coarse plaquette loop `B0`, and the spin labels obey SU(2) fusion at every link.

The restriction `boundary(S) = B0` is not the same as allowing every connected spin network in the character expectation. Assign an odd-spin (half-integer) label to faces of a configuration `O` with `boundary(O)=B0`. An additional face `Q` with even spin may have `boundary(Q) != 0` provided each of its boundary links already belongs to the link set of `O` and the SU(2) fusion inequalities hold at every link. The union `O union {Q}` is connected and fusion-admissible but is absent from the boundary-support list.

## 2. Minimal counterexample at cost 10

Take the coarse loop `B0` to be the boundary of the straight 2 by 2 block of plaquettes in the (0,1) plane. Replacing one of its four faces by a five-face cap gives 16 connected area-8 supports `O` with boundary `B0`; all eight faces of `O` carry spin 1/2, corresponding to `n_f = 1`.

For each such `O`, let `Q` be the omitted block face. All four boundary links of `Q` lie in the link set of `O`. Label `Q` with spin 1 (`n_Q = 2`) and keep the external boundary loop at spin 1/2. At a link shared by two spin-1/2 faces of `O` and the face `Q`, the incident labels are `(1,1,2)`: their sum is 4, even, and twice the maximum is 4, so fusion holds. At boundary links the external label contributes `(1,1)` or `(1,1,2)`, also admissible. The total activity cost is `8 * 1 + 2 = 10`, the smallest possible cost for an even-spin face attached to a boundary-odd support.

The exact lattice audit rebuilt the 8^4 plaquette and link incidence from scratch, selected the 16 area-8 supports with boundary `B0`, and scanned every plaquette outside `O` whose four boundary links lie in the link set of `O`. It found exactly 16 admissible pairs `(O,Q)`; the four distinct `Q` are the four faces of the 2 by 2 block. This proves exhaustiveness at cost 10 over the area-8 sector.

Each of the 16 configurations has exact spin-network amplitude

`A = integral chi_{1/2}(V_P) prod_{f in O} chi_{1/2}(U_f) chi_1(U_Q) dU = 1/128`.

The value was obtained by two independent exact rational evaluators: the first expands characters in powers of the fundamental character and contracts at each link by SU(2) pairings and epsilon tensors; the second contracts fundamental quaternion moments directly on S^3. Both give `1/128` for every pair. Summing the 16 translates gives `16/128 = 1/8` times `rho_{1/2}^8 rho_1`.

The first nonvanishing term of `rho_{1/2}^8 rho_1` is `beta^{8+2} = beta^10` with coefficient 1, so this sector contributes `+(1/8) * [beta^10](rho_{1/2}^8 rho_1) = +1/16384` at order `beta^10`.

## 3. Exhaustive connected-support corrections through cost 16

A forced-frontier search over all connected odd-spin configurations with cost at most 16 produced 4,488 valid even-spin insertions. Removing the insertions with zero mod-2 boundary (the boundary-support configurations) leaves 4,408 missing configurations in 106 symmetry orbits. Exact evaluation of one representative per orbit, with the heavy orbit checked by quaternion moments, gives the following summed amplitudes.

| Monomial | Total cost | Configurations | Amplitude sum |
|---|---:|---:|---:|
| `rho_{1/2}^8 rho_1` | 10 | 16 | `1/8` |
| `rho_{1/2}^{10} rho_1^2` | 14 | 48 | `1/32` |
| `rho_{1/2}^{12} rho_1` | 14 | 576 | `9/32` |
| `rho_{1/2}^4 rho_1^5` | 14 | 16 | `2/81` |
| `rho_{1/2}^{10} rho_1^3` | 16 | 16 | `1/144` |
| `rho_{1/2}^{12} rho_1^2` | 16 | 320 | `7/48` |
| `rho_{1/2}^{14} rho_1` | 16 | 3,368 | `349/256` |
| `rho_{1/2}^8 rho_1^4` | 16 | 32 | `1/108` |
| `rho_{1/2}^3 rho_1^5 rho_{3/2}` | 16 | 16 | `2/81` |

No additional missing configurations occur at total cost 12: the exhaustive searches over connected odd supports with budget at most 8 and over minimal closed-cube bridges return none. All connected insertions have total cost 10, 14, or 16.

## 4. Corrected series and Borel logarithm

Independent pure-Fraction Bessel-ratio arithmetic through `beta^20` was run with the old boundary-support monomial list

`(1/8) rho_{1/2}^4`, `(1/8) rho_{1/2}^8`, `(21/32) rho_{1/2}^{10}`, `(77/512) rho_{1/2}^{12}`, `(89/64) rho_{1/2}^{14}`, `(15007/4096) rho_{1/2}^{16}`, `(10/81) rho_{1/2}^4 rho_1^6`, `(3/256) rho_{1/2}^{13} rho_{3/2}`

and the nine missing monomials of Section 3. The 26 exact assertions reproduce all old coefficients and verify the following.

| Power | Old boundary support | Missing correction | Corrected connected |
|---:|---:|---:|---:|
| 4 | `1/128` | 0 | `1/128` |
| 6 | `-1/768` | 0 | `-1/768` |
| 8 | `1/1536` | 0 | `1/1536` |
| 10 | `509/1105920` | `1/16384` | `1153/2211840` |
| 12 | `-165277/849346560` | `-19/786432` | `-185797/849346560` |
| 14 | `1515833/11890851840` | `12631/849346560` | `1692667/11890851840` |
| 16 | `-3427667/11415217766400` | `65267/13589544960` | `51396613/11415217766400` |
| 18* | `-2733896513/136982613196800` | `-12025021/2283043553280` | `-3455397773/136982613196800` |

The starred `beta^18` row contains only cost-at-most-16 monomial contributions; full `beta^18` additionally requires the cost-18 insertions that are not enumerated here.

For a monomial `C prod rho_{j_f}` the leading `t=2` Borel logarithm coefficient is

`C_log(t=2) = -(2/pi) C prod (2 j_f + 1) N_odd`,

where `N_odd` counts half-integer-spin faces. Writing `C_log = -K/pi`, the old boundary-support pieces sum to `K = 8,372,560` (area 4: 16; area 8: 512; area 10: 13,440; area 12: 14,784; area 14: 637,952; area 16: 7,683,584; mixed cost 16: 11,520 and 10,752). The nine missing monomials contribute total `K = 2,104,704`, dominated by `rho_{1/2}^{14} rho_1` with `K = 1,876,224`, followed by `rho_{1/2}^{12} rho_1^2` with `129,024` and `rho_{1/2}^{12} rho_1` with `82,944`. The corrected cumulative value is `K = 10,477,264`. Every term and every partial sum is positive, and the nearest singularity remains at `t = 2`.

## 5. Kill and retain verdict

- **Killed as full connected `E_c1` values:** the boundary-support coefficients `beta^10 = 509/1105920`, `beta^12 = -165277/849346560`, `beta^14 = 1515833/11890851840`, `beta^16 = -3427667/11415217766400`, the boundary-support cost-at-most-16 `beta^18` value, and the cost-at-most-16 Borel numerator `8,372,560`. In particular the boundary-support `beta^16` value has the wrong sign relative to the connected-universe value `+51396613/11415217766400`.
- **Retained within the restricted boundary-support class only:** all old coefficients, because they are exact for the class of supports whose full boundary equals `B0`. They are not the full connected character expectation if even-spin faces with nonzero boundary are allowed.
- **Retained as corrected:** the connected-universe coefficients of Section 4 through cost 16 and the Borel numerator `10,477,264`.

## 6. Residual scope and open items

- `beta^10` and `beta^12` corrections are exhaustive over all spin configurations, including the disconnected odd-support check at cost at most 12.
- `beta^14` and `beta^16` corrections are exhaustive over all connected odd-face supports and even insertions attached to them. Disconnected odd components consisting of a main support plus a disjoint closed odd two-cycle bridged only through even faces were checked only for the minimal cube, where 928 link-disjoint cubes near the block with budget at most 6 give no valid bridging insertion. Closed odd components of area at least 8 remain a residual caveat for `beta^14` and `beta^16`; they cannot affect `beta^10` or `beta^12`.
- Full `beta^18` requires missing cost-18 insertions; full `beta^20`, all-order Borel cancellation, and the actual finite-coupling 4D SU(2) Wilson bounds remain open.
- The inherited combinatorial constants checked alongside this series (seam polynomials, 2D SU(2) torus normalization, Krawtchouk eigenvalues, channel exponent) pass 224 exact checks with zero failures.

## 7. Reproducibility summary

- `verify_series.py`: pure-stdlib exact Fraction expansion of `rho_{n/2}` through `beta^20`, old and corrected coefficients, missing corrections, and Borel numerators; 26 PASS, 0 FAIL.
- Lattice incidence audit: self-contained reconstruction of the 8^4 plaquette and link incidence; 16 area-8 supports with boundary `B0`, 16 admissible pairs `(O,Q)`, four distinct faces `Q`; PASS.
- Exact amplitude audit: 16 configurations, each amplitude `1/128`, total `1/8`; two independent exact evaluators agree, and an independent DSU plus Gram-projector evaluation gives the same value on the minimal configuration.
- Combined series certificate: old and corrected coefficients in Section 4, Borel numerator values, and the nine-orbit amplitude table in Section 3; all assertions pass.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
